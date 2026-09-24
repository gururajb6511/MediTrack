CREATE DATABASE MedicalReportAnalyser;

USE MedicalReportAnalyser;
CREATE TABLE PATIENT (
    PatientID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    DOB DATE NOT NULL,
    Gender VARCHAR(10),
    PhoneNo VARCHAR(15)
);

CREATE TABLE DOCTOR (
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(100) NOT NULL,
    Specialization VARCHAR(100)
);
CREATE TABLE CONSULTATION (
    ConsultationID INT PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    ConsultDate DATE NOT NULL,
    Reason VARCHAR(255),

    FOREIGN KEY (PatientID)
        REFERENCES PATIENT(PatientID),

    FOREIGN KEY (DoctorID)
        REFERENCES DOCTOR(DoctorID)
);
CREATE TABLE MEDICAL_STAFF (
    StaffID INT PRIMARY KEY,
    StaffName VARCHAR(100) NOT NULL,
    Role VARCHAR(50)
);
CREATE TABLE MEDICAL_REPORT (
    ReportID INT PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    StaffID INT NOT NULL,
    ReportDate DATE NOT NULL,
    ReportType VARCHAR(100),
    Summary TEXT,

    FOREIGN KEY (PatientID)
        REFERENCES PATIENT(PatientID),

    FOREIGN KEY (DoctorID)
        REFERENCES DOCTOR(DoctorID),

    FOREIGN KEY (StaffID)
        REFERENCES MEDICAL_STAFF(StaffID)
);
CREATE TABLE LABORATORY (
    LabID INT PRIMARY KEY,
    LabName VARCHAR(100) NOT NULL,
    PhoneNo VARCHAR(15),
    City VARCHAR(50)
);
CREATE TABLE TEST (
    TestID INT PRIMARY KEY,
    LabID INT NOT NULL,
    TestName VARCHAR(100) NOT NULL,
    Unit VARCHAR(30),
    NormalRange VARCHAR(100),

    FOREIGN KEY (LabID)
        REFERENCES LABORATORY(LabID)
);

CREATE TABLE REPORT_TEST (
    ReportID INT,
    TestID INT,
    ResultValue VARCHAR(100),
    IsAbnormal BOOLEAN,

    PRIMARY KEY (ReportID, TestID),

    FOREIGN KEY (ReportID)
        REFERENCES MEDICAL_REPORT(ReportID),

    FOREIGN KEY (TestID)
        REFERENCES TEST(TestID)
);
INSERT INTO PATIENT
(PatientID, Name, DOB, Gender, PhoneNo)
VALUES
(101, 'Rahul Kumar', '2001-05-14', 'Male', '9876543210'),
(102, 'Ananya Sharma', '2000-08-22', 'Female', '9876543211'),
(103, 'Arjun Reddy', '1999-12-10', 'Male', '9876543212'),
(104, 'Sneha Nair', '2002-03-18', 'Female', '9876543213'),
(105, 'Vikram Singh', '1998-11-05', 'Male', '9876543214'),
(106, 'Kiran Patel', '2001-07-12', 'Male', '9876543215'),
(107, 'Divya Menon', '1999-02-25', 'Female', '9876543216'),
(108, 'Rohan Das', '2000-10-08', 'Male', '9876543217'),
(109, 'Pooja Verma', '2002-06-30', 'Female', '9876543218'),
(110, 'Aditya Joshi', '1997-09-17', 'Male', '9876543219');

INSERT INTO DOCTOR
(DoctorID, DoctorName, Specialization)
VALUES
(201, 'Dr. Anil Kumar', 'Cardiology'),
(202, 'Dr. Priya Sharma', 'General Medicine'),
(203, 'Dr. Rajesh Rao', 'Neurology'),
(204, 'Dr. Meera Nair', 'Endocrinology');

INSERT INTO MEDICAL_STAFF
(StaffID, StaffName, Role)
VALUES
(301, 'Kavya', 'Lab Technician'),
(302, 'Rohit', 'Medical Records Officer'),
(303, 'Neha', 'Lab Technician');
INSERT INTO LABORATORY
(LabID, LabName, PhoneNo, City)
VALUES
(401, 'City Diagnostics', '08040001001', 'Bangalore'),
(402, 'Apollo Diagnostics', '08040001002', 'Bangalore'),
(403, 'HealthCare Labs', '08040001003', 'Mysore');
INSERT INTO TEST
(TestID, LabID, TestName, Unit, NormalRange)
VALUES
(501, 401, 'Blood Glucose', 'mg/dL', '70-100'),
(502, 401, 'Hemoglobin', 'g/dL', '13-17'),
(503, 402, 'Cholesterol', 'mg/dL', '<200'),
(504, 402, 'Vitamin D', 'ng/mL', '30-100'),
(505, 403, 'Blood Pressure', 'mmHg', '90/60-120/80'),
(506, 403, 'Thyroid TSH', 'mIU/L', '0.4-4.0');

INSERT INTO TEST
(TestID, LabID, TestName, Unit, NormalRange)
VALUES
(501, 401, 'Blood Glucose', 'mg/dL', '70-100'),
(502, 401, 'Hemoglobin', 'g/dL', '13-17'),
(503, 402, 'Cholesterol', 'mg/dL', '<200'),
(504, 402, 'Vitamin D', 'ng/mL', '30-100'),
(505, 403, 'Blood Pressure', 'mmHg', '90/60-120/80'),
(506, 403, 'Thyroid TSH', 'mIU/L', '0.4-4.0');

INSERT INTO CONSULTATION
(ConsultationID, PatientID, DoctorID, ConsultDate, Reason)
VALUES
(601, 101, 201, '2022-05-10', 'Routine health checkup'),
(602, 101, 202, '2024-07-15', 'Fatigue and weakness'),
(603, 101, 204, '2026-02-20', 'Blood sugar monitoring'),
(604, 102, 202, '2023-03-12', 'General health checkup'),
(605, 102, 203, '2025-06-18', 'Frequent headaches'),
(606, 103, 201, '2022-11-20', 'Chest discomfort'),
(607, 103, 201, '2025-09-10', 'Follow-up examination'),
(608, 104, 204, '2024-01-25', 'Thyroid checkup'),
(609, 105, 202, '2026-04-05', 'Annual health checkup'),
(610, 106, 202, '2022-08-15', 'Routine health checkup'),
(611, 106, 204, '2025-08-20', 'Follow-up examination'),
(612, 107, 202, '2023-02-10', 'General health checkup'),
(613, 107, 204, '2026-01-15', 'Thyroid checkup'),
(614, 108, 201, '2022-10-12', 'Heart health checkup'),
(615, 108, 202, '2025-10-18', 'Annual health checkup'),
(616, 109, 202, '2023-06-22', 'Routine health checkup'),
(617, 109, 203, '2025-11-14', 'Headache examination'),
(618, 110, 204, '2024-05-16', 'Health examination'),
(619, 110, 201, '2026-03-12', 'Cardiac screening');

INSERT INTO MEDICAL_REPORT
(ReportID, PatientID, DoctorID, StaffID, ReportDate, ReportType, Summary)
VALUES
(701, 101, 201, 301, '2022-05-14', 'Blood Test', 'Routine blood examination'),
(702, 101, 202, 302, '2024-07-18', 'Blood Test', 'Blood glucose and hemoglobin analysis'),
(703, 101, 204, 301, '2026-02-23', 'Diabetes Screening', 'Blood sugar and thyroid evaluation'),
(704, 102, 202, 301, '2023-03-15', 'General Health Report', 'Routine health examination'),
(705, 102, 203, 302, '2025-06-20', 'Neurology Report', 'Investigation for recurring headaches'),
(706, 103, 201, 301, '2022-11-23', 'Cardiac Report', 'Initial cardiac screening'),
(707, 103, 201, 303, '2025-09-13', 'Cardiac Follow-up', 'Follow-up cardiac examination'),
(708, 104, 204, 301, '2024-01-28', 'Thyroid Report', 'Thyroid function evaluation'),
(709, 105, 202, 302, '2026-04-08', 'Annual Health Report', 'Annual health examination'),
(710, 106, 202, 301, '2022-08-18', 'Blood Test', 'Routine blood examination'),
(711, 106, 204, 302, '2025-08-23', 'Health Follow-up', 'Follow-up health examination'),
(712, 107, 202, 301, '2023-02-13', 'General Health Report', 'Routine health examination'),
(713, 107, 204, 303, '2026-01-18', 'Thyroid Report', 'Thyroid function evaluation'),
(714, 108, 201, 301, '2022-10-15', 'Cardiac Report', 'Heart health screening'),
(715, 108, 202, 302, '2025-10-21', 'Annual Health Report', 'Annual health examination'),
(716, 109, 202, 301, '2023-06-25', 'Blood Test', 'Routine blood examination'),
(717, 109, 203, 303, '2025-11-17', 'Neurology Report', 'Neurological examination'),
(718, 110, 204, 302, '2024-05-19', 'General Health Report', 'Health examination'),
(719, 110, 201, 301, '2026-03-15', 'Cardiac Report', 'Cardiac screening');

INSERT INTO REPORT_TEST
(ReportID, TestID, ResultValue, IsAbnormal)
VALUES
(701, 501, '92', FALSE),
(701, 502, '14.2', FALSE),
(701, 503, '180', FALSE),
(702, 501, '108', TRUE),
(702, 502, '13.5', FALSE),
(702, 503, '195', FALSE),
(703, 501, '126', TRUE),
(703, 502, '12.8', TRUE),
(703, 506, '5.2', TRUE),
(704, 501, '89', FALSE),
(704, 502, '13.8', FALSE),
(705, 504, '24', TRUE),
(705, 505, '118/76', FALSE),
(706, 501, '95', FALSE),
(706, 503, '210', TRUE),
(706, 505, '135/85', TRUE),
(707, 503, '190', FALSE),
(707, 505, '122/80', FALSE),
(708, 506, '6.1', TRUE),
(708, 504, '35', FALSE),
(709, 501, '97', FALSE),
(709, 502, '14.1', FALSE),
(709, 503, '175', FALSE),
(710, 501, '94', FALSE),
(710, 502, '13.9', FALSE),
(711, 501, '102', TRUE),
(711, 506, '3.2', FALSE),
(712, 501, '88', FALSE),
(712, 502, '13.6', FALSE),
(713, 506, '4.8', TRUE),
(713, 504, '32', FALSE),
(714, 503, '185', FALSE),
(714, 505, '124/82', TRUE),
(715, 501, '91', FALSE),
(715, 503, '178', FALSE),
(716, 501, '99', FALSE),
(716, 502, '12.9', TRUE),
(717, 504, '28', TRUE),
(717, 505, '120/78', FALSE),
(718, 501, '93', FALSE),
(718, 506, '3.8', FALSE),
(719, 503, '205', TRUE),
(719, 505, '130/84', TRUE);

INSERT INTO TEST
(TestID, LabID, TestName, Unit, NormalRange)
VALUES
(501, 401, 'Blood Glucose', 'mg/dL', '70-100'),
(502, 401, 'Hemoglobin', 'g/dL', '13-17'),
(503, 402, 'Cholesterol', 'mg/dL', '<200'),
(504, 402, 'Vitamin D', 'ng/mL', '30-100'),
(505, 403, 'Blood Pressure', 'mmHg', '90/60-120/80'),
(506, 403, 'Thyroid TSH', 'mIU/L', '0.4-4.0');

INSERT INTO CONSULTATION
(ConsultationID, PatientID, DoctorID, ConsultDate, Reason)
VALUES
(601, 101, 201, '2022-05-10', 'Routine health checkup'),
(602, 101, 202, '2024-07-15', 'Fatigue and weakness'),
(603, 101, 204, '2026-02-20', 'Blood sugar monitoring'),

(604, 102, 202, '2023-03-12', 'General health checkup'),
(605, 102, 203, '2025-06-18', 'Frequent headaches'),

(606, 103, 201, '2022-11-20', 'Chest discomfort'),
(607, 103, 201, '2025-09-10', 'Follow-up examination'),

(608, 104, 204, '2024-01-25', 'Thyroid checkup'),

(609, 105, 202, '2026-04-05', 'Annual health checkup'),

(610, 106, 202, '2022-08-15', 'Routine health checkup'),
(611, 106, 204, '2025-08-20', 'Follow-up examination'),

(612, 107, 202, '2023-02-10', 'General health checkup'),
(613, 107, 204, '2026-01-15', 'Thyroid checkup'),

(614, 108, 201, '2022-10-12', 'Heart health checkup'),
(615, 108, 202, '2025-10-18', 'Annual health checkup'),

(616, 109, 202, '2023-06-22', 'Routine health checkup'),
(617, 109, 203, '2025-11-14', 'Headache examination'),

(618, 110, 204, '2024-05-16', 'Health examination'),
(619, 110, 201, '2026-03-12', 'Cardiac screening');

INSERT INTO MEDICAL_REPORT
(ReportID, PatientID, DoctorID, StaffID, ReportDate, ReportType, Summary)
VALUES
(701, 101, 201, 301, '2022-05-14', 'Blood Test', 'Routine blood examination'),
(702, 101, 202, 302, '2024-07-18', 'Blood Test', 'Blood glucose and hemoglobin analysis'),
(703, 101, 204, 301, '2026-02-23', 'Diabetes Screening', 'Blood sugar and thyroid evaluation'),
(704, 102, 202, 301, '2023-03-15', 'General Health Report', 'Routine health examination'),
(705, 102, 203, 302, '2025-06-20', 'Neurology Report', 'Investigation for recurring headaches'),
(706, 103, 201, 301, '2022-11-23', 'Cardiac Report', 'Initial cardiac screening'),
(707, 103, 201, 303, '2025-09-13', 'Cardiac Follow-up', 'Follow-up cardiac examination'),
(708, 104, 204, 301, '2024-01-28', 'Thyroid Report', 'Thyroid function evaluation'),
(709, 105, 202, 302, '2026-04-08', 'Annual Health Report', 'Annual health examination'),
(710, 106, 202, 301, '2022-08-18', 'Blood Test', 'Routine blood examination'),
(711, 106, 204, 302, '2025-08-23', 'Health Follow-up', 'Follow-up health examination'),
(712, 107, 202, 301, '2023-02-13', 'General Health Report', 'Routine health examination'),
(713, 107, 204, 303, '2026-01-18', 'Thyroid Report', 'Thyroid function evaluation'),
(714, 108, 201, 301, '2022-10-15', 'Cardiac Report', 'Heart health screening'),
(715, 108, 202, 302, '2025-10-21', 'Annual Health Report', 'Annual health examination'),
(716, 109, 202, 301, '2023-06-25', 'Blood Test', 'Routine blood examination'),
(717, 109, 203, 303, '2025-11-17', 'Neurology Report', 'Neurological examination'),
(718, 110, 204, 302, '2024-05-19', 'General Health Report', 'Health examination'),
(719, 110, 201, 301, '2026-03-15', 'Cardiac Report', 'Cardiac screening');

INSERT INTO CONSULTATION
(ConsultationID, PatientID, DoctorID, ConsultDate, Reason)
VALUES
(601, 101, 201, '2022-05-10', 'Routine health checkup'),
(602, 101, 202, '2024-07-15', 'Fatigue and weakness'),
(603, 101, 204, '2026-02-20', 'Blood sugar monitoring'),
(604, 102, 202, '2023-03-12', 'General health checkup'),
(605, 102, 203, '2025-06-18', 'Frequent headaches'),
(606, 103, 201, '2022-11-20', 'Chest discomfort'),
(607, 103, 201, '2025-09-10', 'Follow-up examination'),
(608, 104, 204, '2024-01-25', 'Thyroid checkup'),
(609, 105, 202, '2026-04-05', 'Annual health checkup'),
(610, 106, 202, '2022-08-15', 'Routine health checkup'),
(611, 106, 204, '2025-08-20', 'Follow-up examination'),
(612, 107, 202, '2023-02-10', 'General health checkup'),
(613, 107, 204, '2026-01-15', 'Thyroid checkup'),
(614, 108, 201, '2022-10-12', 'Heart health checkup'),
(615, 108, 202, '2025-10-18', 'Annual health checkup'),
(616, 109, 202, '2023-06-22', 'Routine health checkup'),
(617, 109, 203, '2025-11-14', 'Headache examination'),
(618, 110, 204, '2024-05-16', 'Health examination'),
(619, 110, 201, '2026-03-12', 'Cardiac screening');
-- Query 8: Display patient name, consultation date and reason
-- Query 9: Display patient and doctor names
-- Query 10: Display cardiology consultations
-- Query 11: Medical reports with patient names
-- Query 12: Medical reports with doctor details
-- Query 13: Reports with staff details
-- Query 14: Display abnormal test results
INSERT INTO REPORT_TEST
(ReportID, TestID, ResultValue, IsAbnormal)
VALUES
(701, 501, '92', FALSE),
(701, 502, '14.2', FALSE),
(701, 503, '180', FALSE),

(702, 501, '108', TRUE),
(702, 502, '13.5', FALSE),
(702, 503, '195', FALSE),

(703, 501, '126', TRUE),
(703, 502, '12.8', TRUE),
(703, 506, '5.2', TRUE),

(704, 501, '89', FALSE),
(704, 502, '13.8', FALSE),

(705, 504, '24', TRUE),
(705, 505, '118/76', FALSE),

(706, 501, '95', FALSE),
(706, 503, '210', TRUE),
(706, 505, '135/85', TRUE),

(707, 503, '190', FALSE),
(707, 505, '122/80', FALSE),

(708, 506, '6.1', TRUE),
(708, 504, '35', FALSE),

(709, 501, '97', FALSE),
(709, 502, '14.1', FALSE),
(709, 503, '175', FALSE),

(710, 501, '94', FALSE),
(710, 502, '13.9', FALSE),

(711, 501, '102', TRUE),
(711, 506, '3.2', FALSE),

(712, 501, '88', FALSE),
(712, 502, '13.6', FALSE),

(713, 506, '4.8', TRUE),
(713, 504, '32', FALSE),

(714, 503, '185', FALSE),
(714, 505, '124/82', TRUE),

(715, 501, '91', FALSE),
(715, 503, '178', FALSE),

(716, 501, '99', FALSE),
(716, 502, '12.9', TRUE),

(717, 504, '28', TRUE),
(717, 505, '120/78', FALSE),

(718, 501, '93', FALSE),
(718, 506, '3.8', FALSE),

(719, 503, '205', TRUE),
(719, 505, '130/84', TRUE);
-- Query 25: Complete patient test history
SELECT P.Name AS PatientName,
       M.ReportDate,
       T.TestName,
       R.ResultValue,
       T.Unit,
       R.IsAbnormal
FROM PATIENT P
JOIN MEDICAL_REPORT M
ON P.PatientID = M.PatientID
JOIN REPORT_TEST R
ON M.ReportID = R.ReportID
JOIN TEST T
ON R.TestID = T.TestID
ORDER BY P.PatientID, M.ReportDate;