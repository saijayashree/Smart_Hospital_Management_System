-- Duplicate email
INSERT INTO Patient
(FirstName, LastName, DateOfBirth, Email)
VALUES
('Test', 'User', '2000-01-01', 'arun.kumar@example.com');

-- Invalid patient id
INSERT INTO Appointment
(PatientID, DoctorID, AppointmentDate, Status)
VALUES
(999, 1, NOW(), 'Scheduled');

-- Invalid Status 
INSERT INTO Appointment
(PatientID, DoctorID, AppointmentDate, Status)
VALUES
(1, 1, NOW(), 'Waiting');


-- Negative amount 
INSERT INTO Billing
(AppointmentID, Amount, PaymentStatus, BillDate)
VALUES
(1, -500, 'Paid', CURDATE());