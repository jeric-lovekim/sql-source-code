-- PUP RFID Student Attendance Monitoring System

-- Database
CREATE DATABASE IF NOT EXISTS pup_rfid;
USE pup_rfid;

-- Students Table
CREATE TABLE IF NOT EXISTS students (
    student_id VARCHAR(50) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    rfid_uid VARCHAR(50) NOT NULL UNIQUE,
    course VARCHAR(50),
    year_level VARCHAR(20),
    section VARCHAR(20)
);

-- Attendance Table
CREATE TABLE IF NOT EXISTS attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(50) NOT NULL,
    scan_type ENUM('TIME-IN', 'TIME-OUT') NOT NULL,
    scan_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- Sample Student
-- INSERT INTO students
-- (student_id, full_name, rfid_uid, course, year_level, section)
-- VALUES
-- ('TEST001', 'Test Student', 'B7:48:EA:64', 'DIT', '1', '1');

-- Student Records
SELECT * FROM students;
SELECT * FROM students ORDER BY full_name ASC;

-- Attendance Records
SELECT
    s.student_id,
    s.full_name,
    s.course,
    s.year_level,
    s.section,
    a.scan_type,
    a.scan_time
FROM attendance a
JOIN students s ON a.student_id = s.student_id
ORDER BY a.id DESC;

-- Dashboard Statistics

-- Total Registered Students
SELECT COUNT(*) AS total_students
FROM students;

-- Students Present Today
SELECT COUNT(DISTINCT student_id) AS students_present
FROM attendance
WHERE scan_type = 'TIME-IN'
  AND DATE(scan_time) = CURDATE();

-- Total Time-In Records
SELECT COUNT(*) AS time_in_records
FROM attendance
WHERE scan_type = 'TIME-IN';

-- Total Time-Out Records
SELECT COUNT(*) AS time_out_records
FROM attendance
WHERE scan_type = 'TIME-OUT';

-- Database Structure
SHOW TABLES;
DESCRIBE students;
DESCRIBE attendance;
SHOW CREATE TABLE students;
SHOW CREATE TABLE attendance;
