-- Create a 'Departments' table (Parent Table)
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments 
( 
department_id INT PRIMARY KEY, 
department_name VARCHAR(100) NOT NULL UNIQUE, 
location VARCHAR(50) ); 
-- Create an 'Employees' table (Child Table) 
CREATE TABLE Employees 
( 
employee_id INT PRIMARY KEY, 
first_name VARCHAR(50) NOT NULL, 
last_name VARCHAR(50) NOT NULL, 
email VARCHAR(100) UNIQUE, 
phone_number VARCHAR(20), 
hire_date DATE DEFAULT CURRENT_DATE, salary DECIMAL(10, 2) CHECK (salary > 0), 
department_id INT, 
CONSTRAINT fk_department FOREIGN KEY (department_id) REFERENCES Departments(department_id) 
);


INSERT INTO Departments (department_id, department_name, location)
-- Insert into Departments
VALUES 
(10, 'Human Resources', 'New York'),
(20, 'Engineering', 'San Francisco'),
(30, 'Sales', 'Chicago');

-- Insert into Employees
INSERT INTO Employees (employee_id, first_name, last_name, email, phone_number, hire_date, salary, department_id)
VALUES 
(1, 'John', 'Doe', 'john.doe@example.com', '111-222-3333', '2023-01-15', 60000.00, 20),
(2, 'Jane', 'Smith', 'jane.smith@example.com', '444-555-6666', '2022-03-20', 75000.00, 20),
(3, 'Peter', 'Jones', 'peter.jones@example.com', '777-888-9999', '2024-02-10', 50000.00, 10),
(4, 'Alice', 'Brown', 'alice.brown@example.com', '999-888-7777', CURRENT_DATE, 62000.00, 30);

--SELECT * FROM Departments;
--SELECT * FROM Employees;
UPDATE Employees
SET salary = 65000.00
WHERE employee_id = 1;

-- Update location of 'Sales' department
UPDATE Departments
SET location = 'Dallas'
WHERE department_name = 'Sales';

-- Update phone number and email for employee with ID 1
UPDATE Employees
SET phone_number = '123-456-7890',
    email = 'john.doe.new@example.com'
WHERE employee_id = 1;

-- Step 1: Delete employees in department 10
DELETE FROM Employees
WHERE department_id = 10;

-- Step 2: Now delete the department
DELETE FROM Departments
WHERE department_id = 10;

DELETE FROM Employees WHERE department_id = 10;
DELETE FROM Departments WHERE department_id = 10;

SELECT * FROM Departments;
SELECT * FROM Employees;