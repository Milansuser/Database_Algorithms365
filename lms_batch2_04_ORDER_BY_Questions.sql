/* =====================================================================
   04. ORDER BY
   Sort with ASC (default) / DESC, by one or more columns, by an alias, by a column not shown
   Class questions : 10 (Simple, Medium, Complex)
   Homework        : 20 (5 Simple, 10 Medium, 5 Complex)
   Write your query below each question.
   ===================================================================== */

USE Algorithms;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] Show all departments in alphabetical order of DeptName. Show DeptCode and DeptName.
--     Table: Departments
select * from Departments
select DeptCode,DeptName from Departments Order by DeptName

-- Q2. [Simple] Show the teachers from the highest salary to the lowest. Show FirstName, Designation and Salary.
--     Table: Teachers
select FirstName,Designation,Salary from Teachers order by Salary Desc


-- Q3. [Simple] Show the students from Hubballi in alphabetical order of FirstName.
--     Show FirstName and LastName.
--     Table: Students
select * from Students
select FirstName,LastName from Students where City='Hubballi' order by FirstName

-- Q4. [Simple] Show the teachers by JoiningDate, the earliest first. Show FirstName and JoiningDate.
--     Table: Teachers
select * from Teachers
select FirstName,JoiningDate from Teachers order by JoiningDate DESC

-- Q5. [Medium] Show the students by department (DeptId), and inside each department by CGPA, highest first.
--     Show DeptId, FirstName and CGPA.
--     Table: Students
select * from Students 
select City from Students

-- Q6. [Medium] Show the Active students of the 2025 batch sorted by LastName, then FirstName.
--     Table: Students 

select *from Students where AdmissionYear=2025 and Status='Active' order by LastName,FirstName 

select top 0 * from Students


-- Q7. [Medium] Show the teachers sorted by Designation A to Z, and inside each designation by
--     ExperienceYears, highest first. Show Designation, FirstName and ExperienceYears.
--     Table: Teachers
select * from Teachers

select Designation,FirstName,ExperienceYears 
from Teachers order by Designation asc,ExperienceYears desc

-- Q8. [Complex] Show each teacher's FirstName and yearly salary (Salary x 12) in a column called AnnualSalary,
--     sorted by AnnualSalary, highest first. Use the alias in ORDER BY.
--     Table: Teachers
select * from Teachers
select FirstName,salary*12 as AnnualSalary from Teachers order by AnnualSalary desc

-- Q9. [Complex] Sort all students by CGPA, lowest first. Why do the first-year students appear at the top?
--     Then change the query so that only students who have a CGPA are shown.
--     Table: Students
select * from Students
select *from Students order by CGPA asc

select *from Students where CGPA is not null order by CGPA asc


-- Q10. [Complex] Show only FirstName, LastName and City of students, sorted by State A to Z, then City A to Z,
--      then CGPA highest first. (State and CGPA are used for sorting but not shown.)
--      Table: Students
select * from Students
select FirstName, LastName, City from Students order by State asc,City asc,CGPA desc


/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show the students sorted by LastName, A to Z. Show LastName and FirstName.
--      Table: Students
select * from Students
select LastName, FirstName from Students order by LastName asc

-- HW2. [Simple] Show the teachers sorted by ExperienceYears, highest first. Show FirstName and ExperienceYears.
--      Table: Teachers
select FirstName, ExperienceYears from Teachers order by ExperienceYears desc

-- HW3. [Simple] Show the departments sorted by EstablishedYear, the oldest first. Show DeptCode and EstablishedYear.
--      Table: Departments
select * from Departments
select DeptCode, EstablishedYear from Departments order by EstablishedYear asc

-- HW4. [Simple] Show the Inactive students sorted by FirstName. Show FirstName, LastName and Status.
--      Table: Students
select FirstName,LastName,Status from Students where Status='inactive' order by FirstName

-- HW5. [Simple] Show the students from Belagavi sorted by CGPA, highest first. Show FirstName and CGPA.
--      Table: Students
select * from Students
select FirstName, CGPA from Students where City='Belagavi' order by CGPA desc

-- HW6. [Medium] Show the students sorted by City, then FirstName. Show City and FirstName.
--      Table: Students
select * from Students
select City,FirstName from Students order by City,FirstName

-- HW7. [Medium] Show the teachers sorted by DeptId, then Salary, highest first. Show DeptId, FirstName and Salary.
--      Table: Teachers
select DeptId,FirstName,Salary from Teachers order by DeptId,Salary desc

-- HW8. [Medium] Show the students sorted by AdmissionYear, newest batch first, then by StudentId.
--      Show StudentId, FirstName and AdmissionYear.
--      Table: Students
select StudentId, FirstName, AdmissionYear from Students order by AdmissionYear desc,StudentId

-- HW9. [Medium] Show the female students from Bengaluru sorted by CGPA, highest first. Show FirstName and CGPA.
--      Table: Students
select FirstName,CGPA from Students where Gender='f' and City='Bengaluru' order by CGPA desc 

-- HW10. [Medium] Show the students who have backlogs, sorted by Backlogs (most first), then CGPA (lowest first).
--       Show FirstName, Backlogs and CGPA.
--       Table: Students
select FirstName, Backlogs,CGPA from Students where Backlogs>0 order by Backlogs desc,CGPA asc


-- HW11. [Medium] Show each teacher's full name in a column called TeacherName, sorted by TeacherName.
--       Use the alias in ORDER BY.
--       Table: Teachers
select * from Teachers
select FirstName+' '+LastName as TeacherName from Teachers order by TeacherName asc

-- HW12. [Medium] Show the students sorted by AdmissionType, then FeesPaid, highest first.
--       Show AdmissionType, FirstName and FeesPaid.
--       Table: Students
select * from Students
select AdmissionType, FirstName, FeesPaid from Students order by AdmissionType,FeesPaid desc

-- HW13. [Medium] Show the teachers who joined after 2010, sorted by JoiningDate, newest first.
--       Show FirstName and JoiningDate.
--       Table: Teachers
select * from Teachers
select FirstName,JoiningDate from Teachers where JoiningDate>'2010-01-01' 
order by JoiningDate desc -- date times are in String 

-- HW14. [Medium] Show the departments sorted by Block, then DeptCode. Show Block and DeptCode.
--       Table: Departments
select * from Departments
select Block, DeptCode from Departments order by Block,DeptCode

-- HW15. [Medium] Show the ISE students (DeptId 2) sorted by Gender, then FirstName. Show Gender and FirstName.
--       Table: Students
select * from Students
select Gender, FirstName from Students where DeptId=2 order by Gender, FirstName

-- HW16. [Complex] Show each teacher's FirstName, Salary, and the salary after a 10% raise in a column called
--       NewSalary, sorted by NewSalary, highest first.
--       Table: Teachers
select * from Teachers
select FirstName, Salary*1.10 as NewSalary from Teachers order by NewSalary Desc

-- HW17. [Complex] Show the students from outside Karnataka sorted by State A to Z, then CGPA highest first,
--       then FirstName A to Z. Show State, FirstName and CGPA.
--       Table: Students
select * from Students
select State, FirstName, CGPA from Students where State<>'Karnataka' order by State ,CGPA desc, FirstName asc

-- HW18. [Complex] Show only FirstName and City of students, sorted by DateOfBirth, the youngest first.
--       (DateOfBirth is used for sorting but not shown.)
--       Table: Students
select * from Students
select FirstName, City from Students order by DateOfBirth asc

-- HW19. [Complex] Show each student's FirstName, LastName and GraduationYear (AdmissionYear + 4),
--       sorted by GraduationYear, then LastName.
--       Table: Students
select * from Students
select FirstName, LastName,AdmissionYear + 4 as GraduationYear from Students 
order by GraduationYear,LastName

-- HW20. [Complex] Sort all students by CGPA, highest first. Where do the first-year students (no CGPA) appear now?
--       Compare with the lowest-first order. Show FirstName and CGPA.
--       Table: Students
select * from Students
select FirstName, CGPA from Students order by CGPA desc