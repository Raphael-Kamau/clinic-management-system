-- Create the database for the clinic booking system
CREATE DATABASE ClinicBookingSystem;

USE ClinicBookingSystem;

-- Table 1: Patients
CREATE TABLE
    Patients (
        patient_id INT AUTO_INCREMENT PRIMARY KEY,
        full_name VARCHAR(100) NOT NULL,
        date_of_birth DATE NOT NULL,
        gender ENUM ('Male', 'Female', 'Other') NOT NULL, -- gender selection
        phone_number VARCHAR(15) UNIQUE NOT NULL,
        email VARCHAR(100) UNIQUE
    );

-- Table 2: Doctors
CREATE TABLE
    Doctors (
        doctor_id INT AUTO_INCREMENT PRIMARY KEY,
        full_name VARCHAR(100) NOT NULL,
        specialization VARCHAR(100) NOT NULL,
        phone_number VARCHAR(15) UNIQUE NOT NULL,
        email VARCHAR(100) UNIQUE
    );

-- Table 3: Appointments
CREATE TABLE
    Appointments (
        appointment_id INT AUTO_INCREMENT PRIMARY KEY,
        patient_id INT NOT NULL,
        doctor_id INT NOT NULL,
        appointment_date DATETIME NOT NULL,
        status ENUM ('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
        FOREIGN KEY (patient_id) REFERENCES Patients (patient_id),
        FOREIGN KEY (doctor_id) REFERENCES Doctors (doctor_id)
    );

-- Table 4: Prescriptions
CREATE TABLE
    Prescriptions (
        prescription_id INT AUTO_INCREMENT PRIMARY KEY,
        appointment_id INT NOT NULL UNIQUE,
        medication TEXT NOT NULL,
        dosage VARCHAR(100) NOT NULL,
        instructions TEXT,
        FOREIGN KEY (appointment_id) REFERENCES Appointments (appointment_id)
    );

-- Table 5: MedicalRecords
CREATE TABLE
    MedicalRecords (
        record_id INT AUTO_INCREMENT PRIMARY KEY,
        patient_id INT NOT NULL,
        diagnosis TEXT NOT NULL,
        treatment TEXT,
        record_date DATE NOT NULL,
        FOREIGN KEY (patient_id) REFERENCES Patients (patient_id)
    );

-- Table 6: DoctorSchedules
CREATE TABLE
    DoctorSchedules (
        schedule_id INT AUTO_INCREMENT PRIMARY KEY,
        doctor_id INT NOT NULL,
        available_date DATE NOT NULL,
        start_time TIME NOT NULL,
        end_time TIME NOT NULL,
        FOREIGN KEY (doctor_id) REFERENCES Doctors (doctor_id),
        UNIQUE (doctor_id, available_date, start_time)
    );