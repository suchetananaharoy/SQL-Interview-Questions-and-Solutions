CREATE TABLE Employee (
    Emp_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(30),
    Salary INT,
    City VARCHAR(50),
    Experience INT
);



INSERT INTO Employee VALUES
(1,'Pablo','IT',50000,'Kolkata',2),
(2,'Rahul','HR',40000,'Delhi',1),
(3,'Amit','IT',60000,'Mumbai',4),
(4,'Priya','Finance',70000,'Kolkata',5),
(5,'Neha','HR',45000,'Delhi',2),
(6,'Arjun','IT',80000,'Bangalore',6),
(7,'Sneha','Finance',65000,'Mumbai',4),
(8,'Raj','Sales',55000,'Kolkata',3),
(9,'Ankit','IT',52000,'Delhi',2),
(10,'Riya','HR',42000,'Mumbai',1),
(11,'Vikas','Finance',72000,'Bangalore',5),
(12,'Pooja','Sales',56000,'Kolkata',3),
(13,'Rohit','IT',61000,'Delhi',4),
(14,'Karan','HR',43000,'Mumbai',2),
(15,'Meera','Finance',75000,'Kolkata',6),
(16,'Deepak','Sales',57000,'Bangalore',3),
(17,'Nisha','IT',54000,'Delhi',2),
(18,'Manoj','HR',44000,'Kolkata',1),
(19,'Tina','Finance',68000,'Mumbai',4),
(20,'Sanjay','Sales',59000,'Delhi',3),
(21,'Akash','IT',62000,'Bangalore',4),
(22,'Shreya','HR',46000,'Mumbai',2),
(23,'Abhishek','Finance',77000,'Kolkata',6),
(24,'Komal','Sales',60000,'Delhi',3),
(25,'Rakesh','IT',65000,'Mumbai',5),
(26,'Anjali','HR',47000,'Bangalore',2),
(27,'Tarun','Finance',71000,'Delhi',5),
(28,'Isha','Sales',58000,'Kolkata',3),
(29,'Sourav','IT',69000,'Mumbai',5),
(30,'Divya','HR',48000,'Delhi',3),
(31,'Nitin','Finance',74000,'Bangalore',6),
(32,'Preeti','Sales',61000,'Mumbai',4),
(33,'Yash','IT',70000,'Kolkata',5),
(34,'Simran','HR',49000,'Delhi',3),
(35,'Ajay','Finance',76000,'Mumbai',6),
(36,'Kavya','Sales',62000,'Bangalore',4),
(37,'Harsh','IT',73000,'Delhi',6),
(38,'Monika','HR',50000,'Kolkata',3),
(39,'Vivek','Finance',78000,'Mumbai',7),
(40,'Ritu','Sales',63000,'Delhi',4),
(41,'Aditya','IT',75000,'Bangalore',6),
(42,'Payal','HR',51000,'Mumbai',3),
(43,'Naveen','Finance',79000,'Kolkata',7),
(44,'Sakshi','Sales',64000,'Delhi',4),
(45,'Gaurav','IT',77000,'Mumbai',7),
(46,'Jyoti','HR',52000,'Bangalore',4),
(47,'Mohit','Finance',80000,'Delhi',7),
(48,'Anu','Sales',65000,'Kolkata',5),
(49,'Kishore','IT',78000,'Mumbai',7),
(50,'Rekha','HR',53000,'Delhi',4),
(51,'Ramesh','Finance',81000,'Bangalore',8),
(52,'Tanvi','Sales',66000,'Mumbai',5),
(53,'Prakash','IT',79000,'Kolkata',8),
(54,'Swati','HR',54000,'Delhi',5),
(55,'Ashish','Finance',82000,'Mumbai',8),
(56,'Mitali','Sales',67000,'Bangalore',5),
(57,'Varun','IT',80000,'Delhi',8),
(58,'Sonia','HR',55000,'Mumbai',5),
(59,'Hemant','Finance',83000,'Kolkata',8),
(60,'Ruchi','Sales',68000,'Delhi',6),
(61,'Anurag','IT',81000,'Mumbai',8),
(62,'Pallavi','HR',56000,'Bangalore',5),
(63,'Dinesh','Finance',84000,'Delhi',9),
(64,'Nidhi','Sales',69000,'Kolkata',6),
(65,'Shubham','IT',82000,'Mumbai',9),
(66,'Aarti','HR',57000,'Delhi',6),
(67,'Kunal','Finance',85000,'Bangalore',9),
(68,'Bhavna','Sales',70000,'Mumbai',6),
(69,'Lokesh','IT',83000,'Kolkata',9),
(70,'Rashmi','HR',58000,'Delhi',6),
(71,'Pravin','Finance',86000,'Mumbai',9),
(72,'Geeta','Sales',71000,'Bangalore',7),
(73,'Nikhil','IT',84000,'Delhi',9),
(74,'Suman','HR',59000,'Kolkata',7),
(75,'Umesh','Finance',87000,'Mumbai',10),
(76,'Ranjana','Sales',72000,'Delhi',7),
(77,'Anand','IT',85000,'Bangalore',10),
(78,'Pinky','HR',60000,'Mumbai',7),
(79,'Vijay','Finance',88000,'Kolkata',10),
(80,'Neetu','Sales',73000,'Delhi',8),
(81,'Chandan','IT',86000,'Mumbai',10),
(82,'Kirti','HR',61000,'Bangalore',8),
(83,'Rajat','Finance',89000,'Delhi',10),
(84,'Mona','Sales',74000,'Kolkata',8),
(85,'Suraj','IT',87000,'Mumbai',10),
(86,'Priti','HR',62000,'Delhi',8),
(87,'Alok','Finance',90000,'Bangalore',10),
(88,'Seema','Sales',75000,'Mumbai',8),
(89,'Sachin','IT',88000,'Kolkata',10),
(90,'Tanya','HR',63000,'Delhi',9),
(91,'Kapil','Finance',91000,'Mumbai',10),
(92,'Rupali','Sales',76000,'Bangalore',9),
(93,'Rohini','IT',89000,'Delhi',10),
(94,'Anita','HR',64000,'Kolkata',9),
(95,'Jatin','Finance',92000,'Mumbai',10),
(96,'Shalini','Sales',77000,'Delhi',9),
(97,'Sameer','IT',90000,'Bangalore',10),
(98,'Poonam','HR',65000,'Mumbai',10),
(99,'Vinod','Finance',93000,'Kolkata',10),
(100,'Richa','Sales',78000,'Delhi',10);


select * from Employee



--Show all data
select * 
from Employee


-- Find the 2nd highest salary
select MAX(Salary)
from Employee
where Salary < (select MAX(Salary)
from Employee)


-- Find employees earning more than department average
select * 
from Employee e
where Salary >
(
	select AVG(Salary)
	from Employee
	where Department = e.Department
	
)



-- Rank employees by salary within each department
select *,
	Rank() over(Partition by Department order by Salary DESC) as Salary_Rank
from Employee;

--Show only Name and Salary
SELECT Name, Salary
FROM Employee;


--Show all employees from IT department
select *
from Employee
where Department = 'IT';


--Show employees whose salary is above 60000
select *
from Employee
where Salary > 60000

--Sort salary from highest to lowest
select *
from Employee
order by Salary DESC


--Sort by experience
select *
from Employee
order by Experience


--Find maximum salary
select max(Salary) as max_salary
from Employee


--Find minimum salary
SELECT MIN(Salary)
FROM Employee;


--Count employees
SELECT COUNT(*)
FROM Employee;


--Count employees department-wise
select count(*) as employee
from Employee
group by Department 


--Find average salary by department
select Department, AVG(Salary) as avg_salary
from Employee
group by Department




--Find highest salary department-wise 
select Department, MAX(Salary) as High_salary
from Employee
group by Department


--Departments having average salary above 55000
select Department, AVG(Salary) as avergae_salary
from Employee
group by Department
having AVG(Salary) > 55000

--Find highest salary
SELECT MAX(Salary)
FROM Employee;


--Find second highest salary
select MAX(Salary)
From Employee
where Salary < 
(
select MAX(Salary)
From Employee
)


--Find third highest salary
select Top 1 Salary 
from (
	select Distinct top 3 Salary 
	from Employee
	order by Salary DESC 
) as T 
order by Salary ASC



--SQL Server Solution 2 (Interview Preferred)
with CTE as 
(
	select Salary, 
		Dense_rank() over(order by Salary DESC) as RANKNo
	from Employee 

)
Select Salary
from CTE
where RANKNo = 3;



---Employees earning above average salary
select *
From Employee
where Salary > 
(
	select AVG(Salary)
	from Employee
	
)


--Employees earning below average salary 

select *
From Employee
where Salary <
(
	select AVG(Salary)
	from Employee
	
)

--Highest salary employee

select *
From Employee
where Salary =
(
	select MAX(Salary)
	from Employee
	
)

--Lowest salary employee

select *
From Employee
where Salary =
(
	select MIN(Salary)
	from Employee
	
)

--Employees from Kolkata and salary above 70000
select *
From Employee
where City = 'Kolkata'
and Salary > 70000


-- Employees from IT or Finance
select *
From Employee
where Department In ('IT' , 'Finance')



--Employees whose name starts with A

select *
From Employee
where Name Like 'A%'


--Employees whose name ends with a
select *
From Employee
where Name Like '%a'

--Employees whose name contains 'ra'
select *
From Employee
where Name Like '%ra%'

--Find salary between 50000 and 70000
select *
From Employee
where Salary Between 50000 and 70000


--Second Highest Salary
select MAX(Salary)
from Employee
where Salary <
(
	select MAX(Salary)
	from Employee
)

--Third Highest Salary

select MAX(Salary)
from Employee
where Salary <
(
	select MAX(Salary)
	from Employee
	where Salary <
	(
		select MAX(Salary)
		from Employee
	)
)


--Second Highest Salary Using DENSE_RANK()
WITH CTE AS 
(
	select Salary,
	DENSE_RANK() over(order by Salary DESC) as rnk 
	From Employee 
) 
select Salary
from CTE
where rnk = 3

--Rank Employees by Salary
select Name, Salary,
	RANK() over(Order by Salary DESC) as RankNO
From Employee


-- Dense Rank
select Name, Salary,
	Dense_RANK() over(Order by Salary DESC) as RankNO
From Employee

-- Row Number
select Name, Salary,
	Row_Number() over(Order by Salary DESC) as RankNO
From Employee

--Highest Salary in Each Department 
select *
From 
(
	select *,
	ROW_NUMBER() over
	(
		partition by Department 
		Order by Salary DESC 

	) rn 
	From Employee 
) x 
where rn = 1;


--Employees earning more than department average
SELECT *
from Employee e
where Salary >
(
	Select AVG(Salary)
	from Employee
	where Department = e.Department
)


--Find duplicate salaries
select Salary, Count(*) as Count_Employee 
From Employee
group by Salary
having Count(*) > 1



---Highest Salary using CTE
with CTE as 
(
	select MAX(Salary) as Highest_salary
	from Employee
)
select *
From Employee
where Salary = 
(
	Select Highest_salary
	From CTE
)


--Department-wise Ranking
with CTE as 
(
	Select *,
	DENSE_RANK() over 
	(
		Partition by Department
		Order by Salary DESC
	) as rnk 
	From Employee
)
select *
From CTE


--Difference between WHERE and HAVING
select *
From Employee
where Salary > 50000



SELECT Department,
       AVG(Salary)
FROM Employee
GROUP BY Department
HAVING AVG(Salary) > 60000;



--Find nth highest salary
DECLARE @N INT = 3;

SELECT Salary
FROM
(
    SELECT Salary,
           DENSE_RANK() OVER (ORDER BY Salary DESC) AS RankNo
    FROM Employee
) E
WHERE RankNo = @N;

SELECT MIN(Salary) AS NthHighestSalary
FROM
(
    SELECT DISTINCT TOP 3 Salary
    FROM Employee
    ORDER BY Salary DESC
) AS T;


--Employees having same salary
SELECT *
FROM Employee
WHERE Salary IN
(
    SELECT Salary
    FROM Employee
    GROUP BY Salary
    HAVING COUNT(*) > 1
);


--Department with highest average salary
SELECT Department, AvgSalary
FROM
(
    SELECT Department,
           AVG(Salary) AS AvgSalary,
           RANK() OVER (ORDER BY AVG(Salary) DESC) AS rnk
    FROM Employee
    GROUP BY Department
) AS x
WHERE rnk = 1;

---normal sql code

select Top 1
	Department,
	AVG(Salary) as AvgSalary
From Employee
group by Department
Order by AvgSalary DESC









