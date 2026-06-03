# Hospital Database & Patient Record Management System

**Author:** Abhishek Patil  
**Target Architecture:** Relational (SQL Server / MySQL compatible)  
**Project Classification:** Database Design & Analytics Portfolio

---

## Business Scenario
Modern healthcare clinics face operational bottlenecks stemming from fragmented medical touchpoints, inaccurate patient scheduling logs, and unmitigated revenue leakages from patient defaults ("No-Shows"). 

This project designs and deploys a clean relational system focused on an administrative core module. The solution optimizes operational tracking across three distinct metrics: monitoring medical department workloads, rendering localized patient consultation histories, and isolating financial loss patterns directly correlated to clinic scheduling slots.

---

## Database Design
The system structure emphasizes logical entity-relationship normalization rules, minimizing row anomalies by using localized transactional tracking.
   +-------------------+             +-------------------+
   |      Doctors      |             |     Patients      |
   +-------------------+             +-------------------+
   | PK | DoctorID     |             | PK | PatientID    |
   |    | FirstName    |             |    | FirstName    |
   |    | LastName     |             |    | LastName     |
   |    | Specialty    |             |    | Gender       |
   |    | Department   |             |    | DateOfBirth  |
   |    | ContactNo    |             |    | AdmissionDate|
   +---------+---------+             +---------+---------+
             |                                 |
             +----------------+----------------+
                              |
                              v
                   +---------------------+
                   |    Appointments     |
                   +---------------------+
                   | PK | AppointmentID  |
                   | FK | PatientID      |
                   | FK | DoctorID       |
                   |    | AppointmentDate|
                   |    | Status         |
                   |    | BillingAmount  |
                   +---------------------+

### Primary Entity Elements
* **Doctors:** Maps core data attributes including department lines (Cardiology, Pediatrics, General Medicine).
* **Patients:** Logs clinical identity metrics, tracking baseline demographic data and initial entry timelines.
* **Appointments:** Serves as a transactional junction entity maintaining operational state logs (`Scheduled`, `Completed`, `No-Show`) and billing values.

---

## Project Structure
The repository splits logical development stages into separate execution files to isolate schema deployment from analytics evaluation:

* `01_schema.sql` : Data Definition Language (DDL) scripting. Enforces structural domain integrity constraints and keys.
* `02_inserts.sql` : Scaled mock dataset incorporating balanced demographic profiles and intentional repeat-visit behaviors.
* `03_queries.sql` : Business analytics suite targeting system bottlenecks, scheduling friction, and financial reporting.

---

## Setup Instructions

### Environment Prerequisites
Ensure access to any local modern SQL Server instance, MySQL Workbench environment, or cloud data execution interfaces (such as DB-Fiddle).

### Execution Chain
Execute the system components sequentially within your targeting instance interface:

1. **Build Structures:** Open and run the entirety of `01_schema.sql` to initialize data tables.
2. **Populate Constraints:** Execute `02_inserts.sql` to pipe data profiles into the tracking arrays.
3. **Evaluate Reports:** Execute scripts contained within `03_queries.sql` to generate performance analytics.
