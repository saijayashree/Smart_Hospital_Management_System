
-- SMART HOSPITAL MANAGEMENT SYSTEM


CREATE DATABASE IF NOT EXISTS SmartHospitalDB;
USE SmartHospitalDB;

-- Drop tables in child-to-parent order so this script can be rerun.
DROP TABLE IF EXISTS Billing;
DROP TABLE IF EXISTS Prescription;
DROP TABLE IF EXISTS Appointment;
DROP TABLE IF EXISTS Doctor;
DROP TABLE IF EXISTS Patient;
DROP TABLE IF EXISTS Clinic;

-- 1. CLINIC
CREATE TABLE Clinic (
    ClinicID       INT AUTO_INCREMENT PRIMARY KEY,
    ClinicName     VARCHAR(100),
    City           VARCHAR(50),
    ContactNumber  VARCHAR(20)
) ENGINE=InnoDB;

-- 2. PATIENT
CREATE TABLE Patient (
    PatientID      INT AUTO_INCREMENT PRIMARY KEY,
    FirstName      VARCHAR(50) NOT NULL,
    LastName       VARCHAR(50) NOT NULL,
    DateOfBirth    DATE NOT NULL,
    Gender         VARCHAR(10),
    Phone          VARCHAR(20),
    Email          VARCHAR(100) UNIQUE,
    BloodGroup     VARCHAR(5),
    RegisteredDate DATE
) ENGINE=InnoDB;

-- 3. DOCTOR
-- ClinicID is treated as a foreign key because Doctor contains ClinicID
-- and each doctor is associated with a clinic.
CREATE TABLE Doctor (
    DoctorID           INT AUTO_INCREMENT PRIMARY KEY,
    FirstName          VARCHAR(50) NOT NULL,
    LastName           VARCHAR(50) NOT NULL,
    Specialization     VARCHAR(80),
    ClinicID           INT,
    ConsultationFee    DECIMAL(10,2),
    YearsOfExperience  INT,
    CONSTRAINT chk_doctor_fee CHECK (ConsultationFee >= 0),
    CONSTRAINT fk_doctor_clinic
        FOREIGN KEY (ClinicID) REFERENCES Clinic(ClinicID)
) ENGINE=InnoDB;

-- 4. APPOINTMENT
CREATE TABLE Appointment (
    AppointmentID   INT AUTO_INCREMENT PRIMARY KEY,
    PatientID       INT NOT NULL,
    DoctorID        INT NOT NULL,
    AppointmentDate DATETIME NOT NULL,
    Status          VARCHAR(20),
    Reason          VARCHAR(255),
    CONSTRAINT fk_appointment_patient
        FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    CONSTRAINT fk_appointment_doctor
        FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID),
    CONSTRAINT chk_appointment_status
        CHECK (Status IN ('Scheduled', 'Completed', 'Cancelled', 'No-Show'))
) ENGINE=InnoDB;

-- 5. PRESCRIPTION
CREATE TABLE Prescription (
    PrescriptionID INT AUTO_INCREMENT PRIMARY KEY,
    AppointmentID  INT NOT NULL,
    MedicineName   VARCHAR(100),
    Dosage         VARCHAR(50),
    DurationDays   INT,
    CONSTRAINT fk_prescription_appointment
        FOREIGN KEY (AppointmentID) REFERENCES Appointment(AppointmentID),
    CONSTRAINT chk_prescription_duration CHECK (DurationDays IS NULL OR DurationDays > 0)
) ENGINE=InnoDB;

-- 6. BILLING
CREATE TABLE Billing (
    BillID         INT AUTO_INCREMENT PRIMARY KEY,
    AppointmentID  INT NOT NULL,
    Amount         DECIMAL(10,2),
    PaymentStatus  VARCHAR(20),
    BillDate       DATE,
    CONSTRAINT fk_billing_appointment
        FOREIGN KEY (AppointmentID) REFERENCES Appointment(AppointmentID),
    CONSTRAINT chk_billing_amount CHECK (Amount >= 0),
    CONSTRAINT chk_payment_status
        CHECK (PaymentStatus IN ('Paid', 'Pending', 'Partially Paid', 'Refunded'))
) ENGINE=InnoDB;

-- =========================================================
-- SAMPLE DATA


INSERT INTO Clinic (ClinicName, City, ContactNumber) VALUES
('Meridian Central Clinic', 'Chennai', '04440000001'),
('Meridian North Clinic', 'Chennai', '04440000002'),
('Meridian South Clinic', 'Chennai', '04440000003'),
('Meridian East Clinic', 'Chennai', '04440000004'),
('Meridian West Clinic', 'Coimbatore', '04224000005'),
('Meridian City Clinic', 'Madurai', '04524000006'),
('Meridian Care Clinic', 'Trichy', '04314000007'),
('Meridian Family Clinic', 'Salem', '04274000008'),
('Meridian Health Clinic', 'Vellore', '04164000009'),
('Meridian Regional Clinic', 'Tirunelveli', '04624000010');

-- 10 PATIENTS
INSERT INTO Patient
(FirstName, LastName, DateOfBirth, Gender, Phone, Email, BloodGroup, RegisteredDate)
VALUES
('Arun', 'Kumar', '1995-04-12', 'Male', '9000000001', 'arun.kumar@example.com', 'O+', '2026-01-05'),
('Priya', 'Sharma', '1998-08-21', 'Female', '9000000002', 'priya.sharma@example.com', 'A+', '2026-01-06'),
('Rahul', 'Raj', '1989-02-14', 'Male', '9000000003', 'rahul.raj@example.com', 'B+', '2026-01-07'),
('Divya', 'Mohan', '2000-11-03', 'Female', '9000000004', 'divya.mohan@example.com', 'AB+', '2026-01-08'),
('Karthik', 'Ramesh', '1992-06-19', 'Male', '9000000005', 'karthik.r@example.com', 'O-', '2026-01-09'),
('Meena', 'Devi', '1985-09-25', 'Female', '9000000006', 'meena.devi@example.com', 'A-', '2026-01-10'),
('Vijay', 'Anand', '1978-12-30', 'Male', '9000000007', 'vijay.anand@example.com', 'B-', '2026-01-11'),
('Sneha', 'Priya', '2001-03-17', 'Female', '9000000008', 'sneha.priya@example.com', 'AB-', '2026-01-12'),
('Manoj', 'Kumar', '1990-07-08', 'Male', '9000000009', 'manoj.kumar@example.com', 'O+', '2026-01-13'),
('Lakshmi', 'Narayanan', '1996-01-22', 'Female', '9000000010', 'lakshmi.n@example.com', 'A+', '2026-01-14');

-- 10 DOCTORS
INSERT INTO Doctor
(FirstName, LastName, Specialization, ClinicID, ConsultationFee, YearsOfExperience)
VALUES
('Anitha', 'Rao', 'Cardiology', 1, 800.00, 15),
('Suresh', 'Babu', 'Neurology', 2, 900.00, 12),
('Kavitha', 'Iyer', 'Pediatrics', 3, 600.00, 10),
('Mohan', 'Das', 'Orthopedics', 4, 750.00, 18),
('Rekha', 'Menon', 'Dermatology', 5, 500.00, 8),
('Prakash', 'Kumar', 'General Medicine', 6, 400.00, 20),
('Nirmala', 'Devi', 'Gynecology', 7, 700.00, 14),
('Aravind', 'Raj', 'ENT', 8, 550.00, 9),
('Geetha', 'Sundar', 'Ophthalmology', 9, 650.00, 11),
('Senthil', 'Nathan', 'Oncology', 10, 1000.00, 16);

-- 200 APPOINTMENTS
-- Each row references an existing PatientID (1-10) and DoctorID (1-10).
-- The loop creates 200 appointments with varying dates and statuses.
DROP PROCEDURE IF EXISTS InsertSampleAppointments;

DELIMITER //
CREATE PROCEDURE InsertSampleAppointments()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 200 DO
        INSERT INTO Appointment
            (PatientID, DoctorID, AppointmentDate, Status, Reason)
        VALUES
            (
                MOD(i - 1, 10) + 1,
                MOD(i * 3 - 1, 10) + 1,
                DATE_ADD('2026-02-01 09:00:00', INTERVAL i DAY),
                CASE MOD(i, 4)
                    WHEN 0 THEN 'Completed'
                    WHEN 1 THEN 'Scheduled'
                    WHEN 2 THEN 'Cancelled'
                    ELSE 'No-Show'
                END,
                CASE MOD(i, 5)
                    WHEN 0 THEN 'Routine check-up'
                    WHEN 1 THEN 'Fever and cold'
                    WHEN 2 THEN 'Follow-up consultation'
                    WHEN 3 THEN 'General health concern'
                    ELSE 'Specialist consultation'
                END
            );
        SET i = i + 1;
    END WHILE;
END//
DELIMITER ;

CALL InsertSampleAppointments();
DROP PROCEDURE InsertSampleAppointments;

-- 10 PRESCRIPTIONS
INSERT INTO Prescription
(AppointmentID, MedicineName, Dosage, DurationDays)
VALUES
(1, 'Paracetamol', '500 mg twice daily', 3),
(2, 'Cetirizine', '10 mg once daily', 5),
(3, 'Amoxicillin', '500 mg three times daily', 5),
(4, 'Vitamin D3', '1000 IU once daily', 30),
(5, 'Omeprazole', '20 mg before breakfast', 7),
(6, 'Ibuprofen', '200 mg after food', 3),
(7, 'Azithromycin', '500 mg once daily', 3),
(8, 'Calcium supplement', '500 mg once daily', 30),
(9, 'ORS', 'As directed', 2),
(10, 'Antacid', 'As directed after meals', 5);

-- 10 BILLING RECORDS
INSERT INTO Billing
(AppointmentID, Amount, PaymentStatus, BillDate)
VALUES
(1, 800.00, 'Paid', '2026-02-02'),
(2, 900.00, 'Pending', '2026-02-03'),
(3, 600.00, 'Paid', '2026-02-04'),
(4, 750.00, 'Paid', '2026-02-05'),
(5, 500.00, 'Partially Paid', '2026-02-06'),
(6, 400.00, 'Paid', '2026-02-07'),
(7, 700.00, 'Pending', '2026-02-08'),
(8, 550.00, 'Paid', '2026-02-09'),
(9, 650.00, 'Refunded', '2026-02-10'),
(10, 1000.00, 'Paid', '2026-02-11');

-- =========================================================
-- VERIFICATION QUERIES
-- Each SELECT should show the inserted records.
-- =========================================================
SELECT COUNT(*) AS TotalPatients FROM Patient;
SELECT COUNT(*) AS TotalDoctors FROM Doctor;
SELECT COUNT(*) AS TotalClinics FROM Clinic;
SELECT COUNT(*) AS TotalAppointments FROM Appointment;
SELECT COUNT(*) AS TotalPrescriptions FROM Prescription;
SELECT COUNT(*) AS TotalBills FROM Billing;

-- View  relationships  
SELECT 
    a.AppointmentID,
    p.FirstName AS PatientName,
    d.FirstName AS DoctorName,
    a.AppointmentDate,
    pr.MedicineName,
    b.Amount
FROM Appointment a
JOIN Patient p ON a.PatientID = p.PatientID
JOIN Doctor d ON a.DoctorID = d.DoctorID
LEFT JOIN Prescription pr ON a.AppointmentID = pr.AppointmentID
LEFT JOIN Billing b ON a.AppointmentID 
