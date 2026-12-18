CREATE DATABASE EmployeeDB;
use  EmployeeDB;
CREATE TABLE Employee (
    Emp_id SERIAL PRIMARY KEY,
    Emp_name VARCHAR(100) NOT NULL,
    Emp_age INT,
	EMP_email VARCHAR(100) UNIQUE NOT NULL,
	Emp_mob_no int,
    department VARCHAR(100),
    position VARCHAR(100),
    salary NUMERIC(10, 2)
);

INSERT INTO Employee (Emp_name, Emp_age, EMP_email, Emp_mob_no, department, position, salary) VALUES
('Aarav Sharma', 29, 'aarav.sharma@company.com', 987654321, 'Engineering', 'Software Engineer', 75000.00),
('Priya Patel', 34, 'priya.patel@company.com', 982345678, 'Human Resources', 'HR Manager', 68000.00),
('Rohan Verma', 26, 'rohan.verma@company.com', 971234567, 'Data Analytics', 'Data Analyst', 62000.00),
('Ananya Gupta', 31, 'ananya.gupta@company.com', 998877665, 'Marketing', 'Digital Marketing Specialist', 58000.00),
('Vikram Singh', 41, 'vikram.singh@company.com', 912345678, 'Engineering', 'Engineering Manager', 115000.00),
('Neha Joshi', 28, 'neha.joshi@company.com', 923456789, 'Finance', 'Financial Analyst', 65000.00),
('Siddharth Nair', 35, 'siddharth.nair@company.com', 934567890, 'Sales', 'Account Executive', 72000.00),
('Kavita Reddy', 30, 'kavita.reddy@company.com', 945678901, 'Data Analytics', 'Senior Data Analyst', 82000.00),
('Arjun Malhotra', 24, 'arjun.malhotra@company.com', 956789012, 'Engineering', 'Junior Developer', 52000.00),
('Pooja Desai', 37, 'pooja.desai@company.com', 967890123, 'Operations', 'Operations Lead', 79000.00),
('Rahul Mehta', 33, 'rahul.mehta@company.com', 978901234, 'Product', 'Product Manager', 98000.00),
('Sneha Kulkarni', 27, 'sneha.kulkarni@company.com', 989012345, 'Design', 'UI/UX Designer', 64000.00),
('Amitabh Tiwari', 45, 'amitabh.tiwari@company.com', 990123456, 'Finance', 'Finance Director', 125000.00),
('Divya Menon', 29, 'divya.menon@company.com', 901234567, 'Human Resources', 'Talent Acquisition Specialist', 56000.00),
('Karan Kapoor', 32, 'karan.kapoor@company.com', 911223344, 'Sales', 'Sales Manager', 88000.00),
('Meera Iyer', 38, 'meera.iyer@company.com', 922334455, 'Legal', 'Corporate Counsel', 110000.00),
('Nikhil Choudhary', 25, 'nikhil.choudhary@company.com', 933445566, 'Customer Support', 'Support Specialist', 45000.00),
('Ritu Agarwal', 36, 'ritu.agarwal@company.com', 944556677, 'Marketing', 'Marketing Director', 108000.00),
('Suresh Pillai', 42, 'suresh.pillai@company.com', 955667788, 'IT Support', 'Systems Administrator', 74000.00),
('Tanvi Saxena', 28, 'tanvi.saxena@company.com', 966778899, 'Data Analytics', 'BI Developer', 71000.00),
('Manish Pandey', 34, 'manish.pandey@company.com', 977889900, 'Engineering', 'DevOps Engineer', 92000.00),
('Shruti Bhatia', 31, 'shruti.bhatia@company.com', 988990011, 'Product', 'Associate Product Manager', 76000.00),
('Deepak Yadav', 29, 'deepak.yadav@company.com', 999001122, 'Operations', 'Supply Chain Analyst', 61000.00),
('Swati Mishra', 27, 'swati.mishra@company.com', 910203040, 'Design', 'Graphic Designer', 54000.00),
('Gaurav Jain', 39, 'gaurav.jain@company.com', 920304050, 'Engineering', 'Solutions Architect', 120000.00),
('Anjali Dubey', 26, 'anjali.dubey@company.com', 930405060, 'Human Resources', 'HR Coordinator', 48000.00),
('Abhishek Bose', 33, 'abhishek.bose@company.com', 940506070, 'Sales', 'Business Development Rep', 60000.00),
('Nandini Sen', 30, 'nandini.sen@company.com', 950607080, 'Finance', 'Senior Accountant', 73000.00),
('Varun Chatterjee', 35, 'varun.chatterjee@company.com', 960708090, 'Engineering', 'Backend Developer', 85000.00),
('Komal Trivedi', 28, 'komal.trivedi@company.com', 970809010, 'Marketing', 'Content Strategist', 59000.00),
('Harshvardhan Rao', 44, 'harsh.rao@company.com', 980901020, 'Operations', 'VP of Operations', 135000.00),
('Pallavi Gokhale', 32, 'pallavi.gokhale@company.com', 990102030, 'Data Analytics', 'Data Engineer', 89000.00),
('Tarun Khanna', 27, 'tarun.khanna@company.com', 912121212, 'Customer Support', 'Technical Support Engineer', 55000.00),
('Ishita Banerjee', 29, 'ishita.banerjee@company.com', 923232323, 'Product', 'Product Analyst', 70000.00),
('Pranav Deshmukh', 36, 'pranav.deshmukh@company.com', 934343434, 'Engineering', 'Frontend Developer', 83000.00),
('Madhuri Dixit', 40, 'madhuri.dixit@company.com', 945454545, 'Legal', 'Compliance Officer', 87000.00),
('Yashwant Sinha', 31, 'yashwant.sinha@company.com', 956565656, 'IT Support', 'Network Engineer', 72000.00),
('Bhavna Chauhan', 25, 'bhavna.chauhan@company.com', 967676767, 'Sales', 'Sales Operations Analyst', 57000.00),
('Chetan Bhagat', 38, 'chetan.bhagat@company.com', 978787878, 'Marketing', 'Brand Manager', 84000.00),
('Rekha Nair', 34, 'rekha.nair@company.com', 989898989, 'Finance', 'Payroll Specialist', 61000.00),
('Sandeep Kaur', 30, 'sandeep.kaur@company.com', 990909090, 'Human Resources', 'Learning & Development Lead', 75000.00),
('Mohit Suri', 28, 'mohit.suri@company.com', 913579246, 'Engineering', 'QA Automation Engineer', 69000.00),
('Geeta Phogat', 33, 'geeta.phogat@company.com', 924680135, 'Operations', 'Project Manager', 86000.00),
('Rakesh Roshan', 46, 'rakesh.roshan@company.com', 935791246, 'Sales', 'VP of Sales', 140000.00),
('Sunita Williams', 37, 'sunita.williams@company.com', 946802357, 'Data Analytics', 'Data Science Lead', 112000.00),
('Ajay Devgn', 35, 'ajay.devgn@company.com', 957913468, 'IT Support', 'Information Security Analyst', 94000.00),
('Kajol Mukherjee', 32, 'kajol.mukherjee@company.com', 968024579, 'Design', 'Product Designer', 78000.00),
('Saif Khan', 39, 'saif.khan@company.com', 979135680, 'Product', 'Group Product Manager', 118000.00),
('Kareena Kapoor', 29, 'kareena.kapoor@company.com', 980246791, 'Marketing', 'Social Media Manager', 63000.00),
('Ranbir Kapoor', 26, 'ranbir.kapoor@company.com', 991357802, 'Customer Support', 'Customer Success Manager', 66000.00);

-- 3. DISPLAY ALL EMPLOYEES 

SELECT * FROM Employee;

SELECT * FROM Employee
WHERE Emp_id = 1;

SELECT * FROM Employee
WHERE Emp_id = 45;

SELECT * FROM Employee
ORDER BY Emp_id
LIMIT 5;


SELECT * FROM Employee
WHERE salary = (
    SELECT MAX(salary)
    FROM Employee
    WHERE salary < (SELECT MAX(salary) FROM Employee)
);

-- REMOVE EMPLOYEE

DELETE FROM Employee
WHERE Emp_id = 2;


-- PROMOTE EMPLOYEE (UPDATE POSITION AND SALARY)

UPDATE Employee
SET position = 'Senior Developer',
    salary = 50000
WHERE Emp_id = 2;


-- UPDATE ONLY SALARY

UPDATE Employee
SET salary = 45000
WHERE Emp_id = 2;


-- UPDATE ONLY POSITION

UPDATE Employee
SET position = 'Team Leader'
WHERE Emp_id = 2;


-- SEARCH EMPLOYEE BY NAME

SELECT * FROM Employee
WHERE Emp_name = "Bhavna Chauhan";


-- DISPLAY EMPLOYEES DEPARTMENT-WISE

SELECT * FROM Employee
WHERE department = 'IT';


-- DISPLAY EMPLOYEES IN SALARY DESCENDING ORDER

SELECT * FROM Employee
ORDER BY salary DESC;


--  TOTAL EMPLOYEES

SELECT COUNT(*) AS total_employees
FROM Employee;


-- HIGHEST SALARY

SELECT MAX(salary) AS highest_salary
FROM Employee;


--   LOWEST SALARY

SELECT MIN(salary) AS lowest_salary
FROM Employee;


-- DISPLAY AVERAGE SALARY

SELECT AVG(salary) AS average_salary
FROM Employee;


--  DELETE ALL EMPLOYEE RECORDS

 DELETE FROM Employee;    