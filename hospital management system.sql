-- HOSPITAL MANAGEMENT SYSTEM

CREATE DATABASE Hospital_DB;

USE Hospital_DB;



-- 1. DEPARTMENTS TABLE

CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100)
);


-- 2. DOCTORS TABLE

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone VARCHAR(15) UNIQUE,
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);


-- 3. PATIENTS TABLE

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    age INT CHECK (age >= 0),
    gender VARCHAR(10),
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(200)
);


-- 4. APPOINTMENTS TABLE

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    appointment_status VARCHAR(20) DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id)
    REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id)
    REFERENCES Doctors(doctor_id),
    CHECK (appointment_status IN
    ('Scheduled', 'Completed', 'Cancelled'))
);


-- 5. TREATMENTS TABLE

CREATE TABLE Treatments (
    treatment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT NOT NULL,
    diagnosis VARCHAR(200),
    treatment_details VARCHAR(300),
    treatment_cost DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (appointment_id)
    REFERENCES Appointments(appointment_id),
    CHECK (treatment_cost >= 0)
);


-- 6. PAYMENTS TABLE

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    treatment_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30),
    payment_status VARCHAR(20) DEFAULT 'Paid',
    FOREIGN KEY (treatment_id)
    REFERENCES Treatments(treatment_id),
    CHECK (amount > 0),
    CHECK (payment_status IN ('Paid', 'Pending'))
);


-- INSERT DEPARTMENT DETAILS

INSERT INTO Departments
(department_name, location)
VALUES
('Cardiology', 'First Floor'),
('Neurology', 'Second Floor'),
('Orthopedics', 'Third Floor'),
('Dermatology', 'Fourth Floor'),
('General Medicine', 'Ground Floor');


-- INSERT DOCTOR DETAILS

INSERT INTO Doctors
(doctor_name, specialization, phone, department_id)
VALUES
('Dr. Rajesh', 'Heart Specialist', '9876543210', 1),
('Dr. Priya', 'Neurologist', '9876543211', 2),
('Dr. Kumar', 'Bone Specialist', '9876543212', 3),
('Dr. Anitha', 'Skin Specialist', '9876543213', 4),
('Dr. Arun', 'General Physician', '9876543214', 5);


-- INSERT PATIENT DETAILS

INSERT INTO Patients
(patient_name, age, gender, phone, address)
VALUES
('Arun', 25, 'Male', '9000000001', 'Chennai'),
('Priya', 30, 'Female', '9000000002', 'Madurai'),
('Kumar', 45, 'Male', '9000000003', 'Coimbatore'),
('Divya', 28, 'Female', '9000000004', 'Salem'),
('Rahul', 35, 'Male', '9000000005', 'Trichy'),
('Meena', 50, 'Female', '9000000006', 'Chennai'),
('Sanjay', 40, 'Male', '9000000007', 'Vellore');


-- INSERT APPOINTMENT DETAILS

INSERT INTO Appointments
(patient_id, doctor_id, appointment_date,
 appointment_time, appointment_status)
VALUES
(1, 1, '2026-12-20', '10:00:00', 'Completed'),
(2, 2, '2026-12-21', '11:00:00', 'Completed'),
(3, 3, '2026-12-22', '12:00:00', 'Completed'),
(4, 4, '2026-12-23', '10:30:00', 'Completed'),
(5, 5, '2026-12-24', '09:30:00', 'Scheduled'),
(6, 1, '2026-12-25', '11:30:00', 'Completed'),
(7, 3, '2026-12-26', '14:00:00', 'Cancelled');


-- INSERT TREATMENT DETAILS

INSERT INTO Treatments
(appointment_id, diagnosis, treatment_details, treatment_cost)
VALUES
(1, 'Heart Checkup', 'ECG and consultation', 2500.00),
(2, 'Headache', 'Neurological examination', 1500.00),
(3, 'Bone Pain', 'X-ray and medication', 3000.00),
(4, 'Skin Allergy', 'Skin examination', 1200.00),
(6, 'Blood Pressure', 'BP checkup and consultation', 1800.00);


-- INSERT PAYMENT DETAILS

INSERT INTO Payments
(treatment_id, payment_date, amount,
 payment_method, payment_status)
VALUES
(1, '2026-12-20', 2500.00, 'UPI', 'Paid'),
(2, '2026-12-21', 1500.00, 'Cash', 'Paid'),
(3, '2026-12-22', 2000.00, 'Card', 'Paid'),
(3, '2026-12-22', 1000.00, 'UPI', 'Paid'),
(4, '2026-12-23', 1200.00, 'Cash', 'Paid'),
(5, '2026-12-25', 1800.00, 'UPI', 'Paid');


-- BASIC SQL QUERIES

SELECT * FROM Patients;
SELECT * FROM Doctors;
SELECT * FROM Departments;
SELECT * FROM Appointments;
SELECT * FROM Treatments;
SELECT * FROM Payments;


-- PATIENTS ABOVE AGE 30

SELECT *
FROM Patients
WHERE age > 30;


-- FEMALE PATIENTS

SELECT *
FROM Patients
WHERE gender = 'Female';


-- PATIENTS IN ALPHABETICAL ORDER

SELECT *
FROM Patients
ORDER BY patient_name ASC;


-- TOTAL PATIENTS

SELECT COUNT(*) AS total_patients
FROM Patients;


-- HIGHEST PATIENT AGE

SELECT MAX(age) AS highest_age
FROM Patients;


-- AVERAGE PATIENT AGE

SELECT AVG(age) AS average_age
FROM Patients;


-- UPDATE PATIENT DETAILS

UPDATE Patients
SET phone = '9111111111'
WHERE patient_id = 1;


-- UPDATE APPOINTMENT STATUS

UPDATE Appointments
SET appointment_status = 'Completed'
WHERE appointment_id = 5;


-- DELETE APPOINTMENT AND PATIENT

DELETE FROM Appointments
WHERE appointment_id = 7;

DELETE FROM Patients
WHERE patient_id = 7;


-- PATIENT AND APPOINTMENT JOIN

SELECT
    p.patient_name,
    a.appointment_date,
    a.appointment_time,
    a.appointment_status
FROM Patients p
INNER JOIN Appointments a
ON p.patient_id = a.patient_id;


-- DOCTOR AND DEPARTMENT JOIN

SELECT
    d.doctor_name,
    d.specialization,
    dep.department_name
FROM Doctors d
INNER JOIN Departments dep
ON d.department_id = dep.department_id;


-- PATIENT AND DOCTOR DETAILS

SELECT
    p.patient_name,
    d.doctor_name,
    a.appointment_date
FROM Appointments a
INNER JOIN Patients p
ON a.patient_id = p.patient_id
INNER JOIN Doctors d
ON a.doctor_id = d.doctor_id;


-- PATIENT TREATMENT DETAILS

SELECT
    p.patient_name,
    t.diagnosis,
    t.treatment_details,
    t.treatment_cost
FROM Patients p
INNER JOIN Appointments a
ON p.patient_id = a.patient_id
INNER JOIN Treatments t
ON a.appointment_id = t.appointment_id;


-- LEFT JOIN

SELECT
    p.patient_name,
    a.appointment_date
FROM Patients p
LEFT JOIN Appointments a
ON p.patient_id = a.patient_id;


-- DEPARTMENT-WISE DOCTOR COUNT

SELECT
    dep.department_name,
    COUNT(d.doctor_id) AS total_doctors
FROM Departments dep
LEFT JOIN Doctors d
ON dep.department_id = d.department_id
GROUP BY dep.department_id, dep.department_name;


-- DOCTOR-WISE APPOINTMENT COUNT

SELECT
    d.doctor_name,
    COUNT(a.appointment_id) AS total_appointments
FROM Doctors d
LEFT JOIN Appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name;


-- DEPARTMENTS WITH MORE THAN ONE DOCTOR

SELECT
    dep.department_name,
    COUNT(d.doctor_id) AS total_doctors
FROM Departments dep
JOIN Doctors d
ON dep.department_id = d.department_id
GROUP BY dep.department_id, dep.department_name
HAVING COUNT(d.doctor_id) > 1;


-- TOTAL REVENUE

SELECT SUM(amount) AS total_revenue
FROM Payments
WHERE payment_status = 'Paid';


-- PATIENTS OLDER THAN AVERAGE AGE

SELECT *
FROM Patients
WHERE age > (
    SELECT AVG(age)
    FROM Patients
);


-- MOST EXPENSIVE TREATMENT

SELECT *
FROM Treatments
WHERE treatment_cost = (
    SELECT MAX(treatment_cost)
    FROM Treatments
);


-- DOCTORS WHO HAVE APPOINTMENTS

SELECT *
FROM Doctors
WHERE doctor_id IN (
    SELECT doctor_id
    FROM Appointments
);


-- CREATE VIEW

CREATE VIEW Patient_Appointment_View AS
SELECT
    p.patient_id,
    p.patient_name,
    d.doctor_name,
    dep.department_name,
    a.appointment_date,
    a.appointment_status
FROM Patients p
JOIN Appointments a
ON p.patient_id = a.patient_id
JOIN Doctors d
ON a.doctor_id = d.doctor_id
JOIN Departments dep
ON d.department_id = dep.department_id;


SELECT * FROM Patient_Appointment_View;


-- STORED PROCEDURE

DELIMITER //

CREATE PROCEDURE GetPatientDetails(
    IN input_patient_id INT
)
BEGIN
    SELECT
        p.patient_name,
        p.age,
        p.gender,
        a.appointment_date,
        d.doctor_name
    FROM Patients p
    LEFT JOIN Appointments a
    ON p.patient_id = a.patient_id
    LEFT JOIN Doctors d
    ON a.doctor_id = d.doctor_id
    WHERE p.patient_id = input_patient_id;
END //

DELIMITER ;

CALL GetPatientDetails(1);


-- TRIGGER TO PREVENT OVERPAYMENT

DELIMITER //

CREATE TRIGGER Check_Treatment_Payment
BEFORE INSERT ON Payments
FOR EACH ROW
BEGIN
    DECLARE treatment_amount DECIMAL(10,2);
    DECLARE already_paid DECIMAL(10,2);

    SELECT treatment_cost
    INTO treatment_amount
    FROM Treatments
    WHERE treatment_id = NEW.treatment_id;

    SELECT COALESCE(SUM(amount), 0)
    INTO already_paid
    FROM Payments
    WHERE treatment_id = NEW.treatment_id
    AND payment_status = 'Paid';

    IF NEW.payment_status = 'Paid'
       AND already_paid + NEW.amount > treatment_amount
    THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment exceeds treatment cost';
    END IF;
END //

DELIMITER ;


-- TRANSACTION AND ROLLBACK

START TRANSACTION;

INSERT INTO Payments
(treatment_id, payment_date, amount,
 payment_method, payment_status)
VALUES
(1, '2026-12-27', 500.00, 'Cash', 'Pending');

ROLLBACK;


-- TRANSACTION AND COMMIT

START TRANSACTION;

UPDATE Patients
SET address = 'Chennai, Tamil Nadu'
WHERE patient_id = 1;

COMMIT;


-- FINAL PROJECT REPORTS

-- TOTAL PATIENTS

SELECT COUNT(*) AS Total_Patients
FROM Patients;


-- TOTAL DOCTORS

SELECT COUNT(*) AS Total_Doctors
FROM Doctors;


-- TOTAL APPOINTMENTS

SELECT COUNT(*) AS Total_Appointments
FROM Appointments;


-- APPOINTMENT STATUS REPORT

SELECT
    appointment_status,
    COUNT(*) AS total
FROM Appointments
GROUP BY appointment_status;


-- TREATMENT AND PAYMENT REPORT

SELECT
    t.treatment_id,
    p.patient_name,
    t.diagnosis,
    t.treatment_cost,
    COALESCE(
        SUM(
            CASE
                WHEN pay.payment_status = 'Paid'
                THEN pay.amount
                ELSE 0
            END
        ), 0
    ) AS amount_paid
FROM Treatments t
JOIN Appointments a
ON t.appointment_id = a.appointment_id
JOIN Patients p
ON a.patient_id = p.patient_id
LEFT JOIN Payments pay
ON t.treatment_id = pay.treatment_id
GROUP BY
    t.treatment_id,
    p.patient_name,
    t.diagnosis,
    t.treatment_cost;