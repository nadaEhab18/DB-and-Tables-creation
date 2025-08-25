Create Database SD37_Company

create table Department
(
DeptNo int  Primary key ,
DeptName nvarchar(20) , 
LocDepartment Nchar(2) default 'NY'
Constraint LocDepartment_Department_In CHECK(LocDepartment IN ('NY','DS','KW'))

)

Create Table Employee
(
EmpNo int Primary key identity(1,1),
Emp_Fname varchar(10) Not Null,
Emp_Lname varchar(20) Not Null,
DeptNo int ,
Salary INT UNIQUE CHECK (Salary > 700 AND Salary < 6000),

constraint FK_Employee_DeptNo foreign key (DeptNo) 
									   references Department(DeptNo)
)ON SECONDARY;


Create Table Project
(
ProjectNo int Primary Key ,
projectName varchar(10) Not null ,
Budget int Null
)


Create table Work_On
(
EmpNo int Not Null,
ProjectNo int Not Null ,
Job varchar(10) Null ,
Enter_Date Date Not Null default (GETDate())


constraint PK_Work_On_EmpNo primary key (EmpNo,ProjectNo),
Constraint EmpNo_Work_on_FK Foreign Key (EmpNo) REFERENCES Employee(EmpNo),
Constraint ProjectNo_Work_on_FK Foreign Key (ProjectNo) REFERENCES Project(ProjectNo)
)

Alter Table Employee
Add TelephoneNumber varchar(11) 

Alter Table Employee
Drop Column TelephoneNumber


/*
5. Delete the primary key of the Employee table. Why it will not work?
a. Can a Primary key refer to Unique key instead of Foreign key?

==> 
Why it might not work?
If the Employee.EmpNo is referenced as a foreign key in another table (like works_on), SQL Server will prevent deleting the primary key to preserve referential integrity.

? Can a Primary Key refer to a Unique key instead of a Foreign Key?
? No. A primary key is not allowed to reference anything. Only foreign keys can reference:

A primary key

Or a unique key in another table.

? So yes — a foreign key can reference a unique key. But not the other way around.
*/


-- Insert INTO Employee Table
Insert INTO Company.Employee
( Emp_Fname , Emp_Lname , DeptNo ,Salary)
Values 
('Nada','Ehab',3,2500),
('Aya','Ali',2,3500),
('Ahmed','Mohamed',1,4500)



-- Insert INTO Department Table
INSERT INTO Company.Department (DeptNo, DeptName, LocDepartment)
VALUES 
(1, 'IT', 'NY'),
(2, 'HR', 'DS'),
(3, 'Finance', 'KW');


-- Insert INTO Project Table
INSERT INTO Project(ProjectNo, ProjectName,Budget)
VALUES 
(1,'Apollo', 12000),
(2, 'Geminna', 15000),
(3,'Lool', 16000);


-- Insert INTO Works_On table 
INSERT INTO Work_On (EmpNo, ProjectNo, Job,Enter_Date)
VALUES (2,1, 'Analyst','2006.10.01'),
 (3,3, 'Manager','2016.9.12'),
 (4,2, 'Analyst','2025.8.13');

select * from Company.Employee


--- Update & Delete Data From Tables ---
select * from Company.Employee

-- update in Table Employee --
UPDATE Company.Employee
SET Salary = 4000
WHERE Salary = 2500;


-- update in Table Department --
select * from Company.Department
UPDATE Company.Department
SET DeptName = 'DataEng'
WHERE DeptName = 'IT';

-- update in Table Project --
select * from Project
UPDATE Project
SET projectName = 'Mercury'
WHERE projectName = 'Apollo';


-- update in Table Work_On --
select * from Work_On
UPDATE Work_On
SET Job = 'Manager'
WHERE ProjectNo = 2;


-- Delete in Table Employee --
DELETE FROM Work_On WHERE EmpNo = 2;
DELETE FROM Company.Employee WHERE EmpNo = 2;

select * from Work_On
select * from Company.Employee

--Add new employee with EmpNo =11111 In the works_on table [Is there error what is it].
INSERT INTO Work_On (EmpNo, ProjectNo, Job,Enter_Date)
VALUES (11111, 1, 'Engineer','2018.10.01');
/*
=> it will appear error as EmpNo with value 11111 is not exits in Employee table
EmpNo in Work_On is foregin key where it point to EmpNo in Employee table 

**********************************************************************
-- Change the employee number 10102  to 11111  in the works on table [is there error what is it].*/
Select * from Work_On
UPDATE Work_On
SET EmpNo = 11111
WHERE EmpNo = 10102;

/*
The UPDATE statement conflicted with the FOREIGN KEY constraint
11111 doesn't exist in Employee, so you can’t reference it.
*/

--****************************************************

-- Modify the employee number 10102 in the employee table to 22222. [is there error what is it].
UPDATE Company.Employee
SET EmpNo = 22222
WHERE EmpNo = 10102; --> 10102

--Cannot update identity column 'EmpNo'.
-- The UPDATE statement conflicted with the REFERENCE constraint...
--Because works_on still has EmpNo = 10102, you can't change the PK without first updating the referencing foreign key.

--**************************************

-- Delete the employee with id 10102
Select * from Company.Employee
DELETE FROM Company.Employee
WHERE EmpNo = 10102; -- 10102

/*

(0 rows affected)
as i do not have EmpNo = 10102
*/
