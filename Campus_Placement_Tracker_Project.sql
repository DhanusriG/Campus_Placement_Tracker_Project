-- Database creation
CREATE DATABASE CampusPlacement;
USE CampusPlacement;

-- Students table
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    department VARCHAR(50),
    cgpa DECIMAL(3,2),
    graduation_year INT
);

-- Companies table
CREATE TABLE Companies (
    company_id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(50) NOT NULL,
    industry VARCHAR(50),
    package_offered DECIMAL(10,2)
);

-- Placements table (relationship between students & companies)
CREATE TABLE Placements (
    placement_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    company_id INT,
    placement_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (company_id) REFERENCES Companies(company_id)
);

-- Insert sample data
INSERT INTO Students (name, department, cgpa, graduation_year) VALUES
('Dhanusri Gandi', 'CSE', 8.5, 2025),
('Raj Kumar', 'ECE', 7.8, 2025),
('Meena Reddy', 'IT', 8.9, 2025),
('Vikram Sharma', 'CSE', 7.5, 2025);

INSERT INTO Companies (company_name, industry, package_offered) VALUES
('Cognizant', 'IT Services', 6.5),
('TCS', 'IT Services', 5.8),
('Google', 'Tech', 20.0);

INSERT INTO Placements (student_id, company_id, placement_date) VALUES
(1, 1, '2025-02-15'),
(2, 2, '2025-02-20'),
(3, 3, '2025-03-01'),
(1, 2, '2025-03-10');

-- Example Queries
-- 1. List all students placed along with company names
SELECT s.name, c.company_name, c.package_offered
FROM Students s
JOIN Placements p ON s.student_id = p.student_id
JOIN Companies c ON p.company_id = c.company_id;

-- 2. Find average package offered for CSE students
SELECT AVG(c.package_offered) AS avg_package
FROM Students s
JOIN Placements p ON s.student_id = p.student_id
JOIN Companies c ON p.company_id = c.company_id
WHERE s.department = 'CSE';

-- 3. Count of students placed in each company
SELECT c.company_name, COUNT(p.student_id) AS num_students
FROM Companies c
LEFT JOIN Placements p ON c.company_id = p.company_id
GROUP BY c.company_name;