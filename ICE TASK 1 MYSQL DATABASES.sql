CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10,2),
    HireDate DATE,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Projects (
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(100),
    Budget DECIMAL(10,2),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'Human Resources'),
(2, 'Engineering'),
(3, 'Marketing'),
(4, 'Finance');

INSERT INTO Employees (EmployeeID, FirstName, LastName, Salary, HireDate, DepartmentID) VALUES
(101, 'John', 'Smith', 65000.00, '2019-03-15', 1),
(102, 'Sarah', 'Johnson', 82000.00, '2021-06-01', 2),
(103, 'Michael', 'Brown', 75000.00, '2020-11-20', 2),
(104, 'Emily', 'Davis', 58000.00, '2018-07-09', 1),
(105, 'David', 'Wilson', 91000.00, '2022-01-10', 3),
(106, 'Jessica', 'Taylor', 69000.00, '2019-09-25', 4),
(107, 'Daniel', 'Anderson', 73000.00, '2020-02-14', 2),
(108, 'Ashley', 'Thomas', 60000.00, '2017-12-05', 3),
(109, 'Matthew', 'Jackson', 88000.00, '2023-04-18', 4),
(110, 'Amanda', 'White', 71000.00, '2021-08-30', 1);

INSERT INTO Projects (ProjectID, ProjectName, Budget, DepartmentID) VALUES
(201, 'Employee Onboarding System', 45000.00, 1),
(202, 'Cloud Migration', 95000.00, 2),
(203, 'Marketing Campaign 2026', 62000.00, 3),
(204, 'Financial Audit Tool', 58000.00, 4),
(205, 'AI Integration', 105000.00, 2),
(206, 'Brand Redesign', 70000.00, 3);


-- First name, last name, and salary of all employees
SELECT FirstName, LastName, Salary
FROM Employees;

--Employees whose salary is greater than 70,000
SELECT *
FROM Employees
WHERE Salary > 70000;

--Employees hired after 2020-01-01
SELECT *
FROM Employees
WHERE HireDate > '2020-01-01';

-- Employees working in DepartmentID = 1
SELECT *
FROM Employees
WHERE DepartmentID = 1;

--Projects with a budget greater than 60,000
SELECT *
FROM Projects
WHERE Budget > 60000;

-- Employees sorted by salary in descending order
SELECT *
FROM Employees
ORDER BY Salary DESC;