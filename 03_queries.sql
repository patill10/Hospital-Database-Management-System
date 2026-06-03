-- Author: Abhishek Patil
-- Description: Business Optimization and Operational Queries

-- Query 1: Department Demand & Realized Revenue Metrics
SELECT 
    d.Department,
    COUNT(DISTINCT a.PatientID) AS UniquePatientsTreated,
    COUNT(a.AppointmentID) AS TotalBookedSlots,
    SUM(CASE WHEN a.Status = 'Completed' THEN a.BillingAmount ELSE 0 END) AS CollectedRevenue,
    ROUND(AVG(CASE WHEN a.Status = 'Completed' THEN a.BillingAmount ELSE NULL END), 2) AS AvgTicketSize
FROM Doctors d
INNER JOIN Appointments a ON d.DoctorID = a.DoctorID
GROUP BY d.Department
ORDER BY CollectedRevenue DESC;

-- Query 2: Patient Timeline Audit Lookup (Targeting Patient 1)
SELECT 
    a.AppointmentDate,
    CONCAT(p.FirstName, ' ', p.LastName) AS PatientName,
    CONCAT('Dr. ', d.FirstName, ' ', d.LastName) AS DoctorName,
    d.Specialty,
    a.Status,
    a.BillingAmount
FROM Appointments a
INNER JOIN Patients p ON a.PatientID = p.PatientID
INNER JOIN Doctors d ON a.DoctorID = d.DoctorID
WHERE p.PatientID = 1
ORDER BY a.AppointmentDate ASC;

-- Query 3: Revenue Leakage Troubleshooting Report
SELECT 
    CONCAT('Dr. ', d.FirstName, ' ', d.LastName) AS DoctorName,
    d.Department,
    SUM(CASE WHEN a.Status = 'Completed' THEN a.BillingAmount ELSE 0 END) AS RealizedRevenue,
    SUM(CASE WHEN a.Status = 'No-Show' THEN a.BillingAmount ELSE 0 END) AS RevenueLost,
    CASE 
        WHEN SUM(CASE WHEN a.Status = 'No-Show' THEN 1 ELSE 0 END) >= 2 THEN 'Action Required: Flagged for Pre-payment Rules'
        ELSE 'Acceptable Attendance Metric'
    END AS OperationalRecommendation
FROM Doctors d
INNER JOIN Appointments a ON d.DoctorID = a.DoctorID
GROUP BY d.DoctorID, d.FirstName, d.LastName, d.Department
ORDER BY RevenueLost DESC;