-- Simple SQL Project: Employee Management System
-- This script creates a basic database schema for managing employees, departments, and projects.

-- 1. Create Tables
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL,
    location VARCHAR(50)
);

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dept_id INT,
    salary DECIMAL(10, 2),
    hire_date DATE,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    emp_id INT,
    budget DECIMAL(15, 2),
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
);

-- 2. Insert Sample Data
INSERT INTO Departments (dept_id, dept_name, location) VALUES (1, 'HR', 'New York');
INSERT INTO Departments (dept_id, dept_name, location) VALUES (2, 'Engineering', 'San Francisco');
INSERT INTO Departments (dept_id, dept_name, location) VALUES (3, 'Marketing', 'London');

INSERT INTO Employees (emp_id, first_name, last_name, dept_id, salary, hire_date) 
VALUES (101, 'John', 'Doe', 2, 85000, '2022-01-15');
INSERT INTO Employees (emp_id, first_name, last_name, dept_id, salary, hire_date) 
VALUES (102, 'Jane', 'Smith', 2, 92000, '2021-05-20');
INSERT INTO Employees (emp_id, first_name, last_name, dept_id, salary, hire_date) 
VALUES (103, 'Mike', 'Johnson', 1, 60000, '2023-03-10');
INSERT INTO Employees (emp_id, first_name, last_name, dept_id, salary, hire_date) 
VALUES (104, 'Sarah', 'Williams', 3, 75000, '2022-11-05');

INSERT INTO Projects (project_id, project_name, emp_id, budget) 
VALUES (501, 'Cloud Migration', 101, 500000);
INSERT INTO Projects (project_id, project_name, emp_id, budget) 
VALUES (502, 'AI Chatbot', 102, 300000);
INSERT INTO Projects (project_id, project_name, emp_id, budget) 
VALUES (503, 'Annual Recruitment', 103, 50000);

-- 3. Sample Queries

-- Select all employees with their department names
SELECT e.first_name, e.last_name, d.dept_name 
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id;

-- Calculate average salary by department
SELECT d.dept_name, AVG(e.salary) as avg_salary
FROM Departments d
JOIN Employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- Find employees working on projects with budget > 100000
SELECT e.first_name, e.last_name, p.project_name, p.budget
FROM Employees e
JOIN Projects p ON e.emp_id = p.emp_id
WHERE p.budget > 100000;
