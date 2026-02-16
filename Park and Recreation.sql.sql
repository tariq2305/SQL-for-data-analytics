DROP DATABASE IF EXISTS `Parks_and_Recreation`;
CREATE DATABASE `Parks_and_Recreation`;
USE `Parks_and_Recreation`;


CREATE TABLE employee_demographics (
  employee_id INT NOT NULL,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  age INT,
  gender VARCHAR(10),
  birth_date DATE,
  PRIMARY KEY (employee_id)
);

CREATE TABLE employee_salary (
  employee_id INT NOT NULL,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  occupation VARCHAR(50),
  salary INT,
  dept_id INT
);


INSERT INTO employee_demographics (employee_id, first_name, last_name, age, gender, birth_date)
VALUES
(1,'Leslie', 'Knope', 44, 'Female','1979-09-25'),
(3,'Tom', 'Haverford', 36, 'Male', '1987-03-04'),
(4, 'April', 'Ludgate', 29, 'Female', '1994-03-27'),
(5, 'Jerry', 'Gergich', 61, 'Male', '1962-08-28'),
(6, 'Donna', 'Meagle', 46, 'Female', '1977-07-30'),
(7, 'Ann', 'Perkins', 35, 'Female', '1988-12-01'),
(8, 'Chris', 'Traeger', 43, 'Male', '1980-11-11'),
(9, 'Ben', 'Wyatt', 38, 'Male', '1985-07-26'),
(10, 'Andy', 'Dwyer', 34, 'Male', '1989-03-25'),
(11, 'Mark', 'Brendanawicz', 40, 'Male', '1983-06-14'),
(12, 'Craig', 'Middlebrooks', 37, 'Male', '1986-07-27');


INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES
(1, 'Leslie', 'Knope', 'Deputy Director of Parks and Recreation', 75000,1),
(2, 'Ron', 'Swanson', 'Director of Parks and Recreation', 70000,1),
(3, 'Tom', 'Haverford', 'Entrepreneur', 50000,1),
(4, 'April', 'Ludgate', 'Assistant to the Director of Parks and Recreation', 25000,1),
(5, 'Jerry', 'Gergich', 'Office Manager', 50000,1),
(6, 'Donna', 'Meagle', 'Office Manager', 60000,1),
(7, 'Ann', 'Perkins', 'Nurse', 55000,4),
(8, 'Chris', 'Traeger', 'City Manager', 90000,3),
(9, 'Ben', 'Wyatt', 'State Auditor', 70000,6),
(10, 'Andy', 'Dwyer', 'Shoe Shiner and Musician', 20000, NULL),
(11, 'Mark', 'Brendanawicz', 'City Planner', 57000, 3),
(12, 'Craig', 'Middlebrooks', 'Parks Director', 65000,1);



CREATE TABLE parks_departments (
  department_id INT NOT NULL AUTO_INCREMENT,
  department_name varchar(50) NOT NULL,
  PRIMARY KEY (department_id)
);

INSERT INTO parks_departments (department_name)
VALUES
('Parks and Recreation'),
('Animal Control'),
('Public Works'),
('Healthcare'),
('Library'),
('Finance');



/*-select statement operation performed here */
select * from employee_salary;
select * from employee_demographics;
select * from parks_departments;



/*performing operation on select and where clause        */
select first_name,last_name, salary, occupation from employee_salary
where salary>=50000;



/*performing operation on order_by,group _by*/
select occupation from employee_salary
group by occupation;

select first_name from employee_demographics
order by last_name;






/*performing join operations */
select * from employee_demographics
Inner join  employee_salary
on employee_demographics.employee_id= employee_salary.employee_id;

/*Left join*/
Select * from employee_demographics as demo
left join employee_salary as sal
on demo.employee_id=sal.employee_id;

/*Right join*/
Select * from employee_demographics as demo
right join employee_salary as sal
on demo.employee_id=sal.employee_id;


/*Subqueries*/
select max(salary) 
from employee_salary 
where salary<( 
select max(salary) from employee_salary
where salary<(
	select max(salary) from employee_salary
	) 
);

/*aggregates (SUM,AVG)*/
select max(salary) from employee_salary;
select sum(salary) from employee_salary;

/*creating views for analysis*/
CREATE OR REPLACE VIEW employee_master_analysis AS
SELECT 
    d.employee_id,
    d.first_name,
    d.last_name,
    d.age,
    d.gender,
    s.occupation,
    s.salary,
    s.dept_id,
    -- Analysis Column: Categorize salary levels automatically
    CASE 
        WHEN s.salary >= 70000 THEN 'High'
        WHEN s.salary BETWEEN 45000 AND 69999 THEN 'Mid'
        ELSE 'Entry'
    END AS salary_bracket
FROM employee_demographics d
JOIN employee_salary s 
    ON d.employee_id = s.employee_id;

SELECT gender, AVG(salary) 
FROM employee_master_analysis 
GROUP BY gender;


/*creating index*/
-- This speeds up the JOIN between demographics and salary
CREATE UNIQUE INDEX idx_employee_id ON employee_demographics(employee_id);

/*search optimization*/
-- Speeds up: WHERE last_name = 'Smith'
CREATE INDEX idx_last_name ON employee_demographics(last_name);

-- Speeds up: WHERE salary > 50000
CREATE INDEX idx_salary ON employee_salary(salary);

/*checking id index is working or not */
EXPLAIN SELECT * FROM employee_salary WHERE salary > 75000;