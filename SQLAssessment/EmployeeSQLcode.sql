Create table if not exists data_science_team (
	emp_id varchar(255) primary key references emp_record_table(emp_id),
	first_name varchar(255),
	last_name varchar(255),
	gender varchar(255),
	role varchar(255),
	dept varchar(255),
	exp integer,
	country varchar(255),
	continent varchar(255)
	);

create table if not exists emp_record_table (
	emp_id varchar(255) primary key,
	first_name varchar(255),
	last_name varchar(255),
	gender varchar(255),
	role varchar(255),
	dept varchar(255),
	exp integer,
	country varchar(255),
	continent varchar(255),
	salary integer,
	emp_rating integer,
	manager_id varchar(255),
	proj_id varchar(255) references proj_table(project_id)
	);

create table if not exists proj_table (
	project_id varchar(255) primary key,
	proj_name varchar(255),
	domain varchar(255),
	start_date date,
	closure_date date,
	dev_qtr varchar(255),
	status varchar(255)
	);

-- return emp id, fname, lname, gender, dept from emp rec table

SELECT 
emp_id,
first_name,
last_name,
gender,
dept
from emp_record_table ert 
order by emp_id asc;

/* return emp id, fname, lname, gender, dept, emp rating if emprating is 
	less than 2, greater than 4, and between 2 and 4   */

SELECT 
emp_id,
first_name,
last_name,
gender,
dept,
emp_rating,
CASE 	
	when emp_rating < 2 
	then 'less than 2'
	when emp_rating > 4
	then 'greater than 4'
	else 'between 2 and 4'
END AS emp_rating_desc
FROM 
emp_record_table ert 
order by emp_rating desc
;

/* concat fname, lname of employees in finance, give result column alias as name */

SELECT 
concat(first_name,' ',last_name) as name,
dept
FROM 
emp_record_table
where dept like 'finance'
;

/* emp id, fname, role, dept of employees who hold leadership (managers, president, ceo) */

select
emp_id,
first_name,
role,
dept
FROM 
emp_record_table
where role like 'manager'
or role like 'president'
or role like 'ceo'
;

/* list all emps from healthcare and finance using union or union all */

select *
from 
emp_record_table  
WHERE dept like 'healthcare'
union all
select *
from
emp_record_table 
where dept like 'finance'
;

/* list emp details as emp id, fname,lname, role, dept, and rating by dept
 * include emp rating w/ max emp rating for department
 */

select
emp_id,
first_name,
last_name,
role,
dept,
emp_rating,
max(emp_rating) over (partition by dept) as emp_max_rating
from
emp_record_table
;


/* calculate the min and max salary of the emp in each role */

SELECT 
role,
min(salary) as min_salary,
max(salary) as max_salary
FROM 
emp_record_table 
group by role;


/* assign ranks to each emp based on experience */

SELECT 
emp_id,
first_name,
last_name,
exp,
rank() over(
	order by exp desc
	) as exp_rank
FROM 
emp_record_table;

/* create a view that displays emps in various countries whose salary is more than 6k */

create view Country_emp_salary as
	SELECT 
	emp_id,
	first_name,
	last_name, 
	role,
	dept,
	salary,
	country
	from 
	emp_record_table 
	where salary > 6000
	order by country;
	
/* write nested query for emps w/ exp of more than 10 years */

select
emp_id,
first_name,
last_name,
role,
dept,
salary,
exp
from
emp_record_table
where exp in (
	select 
	exp 
	from
	emp_record_table
	where exp > 10
	)
;

/*  in the project table to check whether the job profile assigned to each employee in the data science team matches the organization’s set standard.The standard being:
For an employee with experience less than or equal to 2 years assign 'JUNIOR DATA SCIENTIST',
For an employee with the experience of 2 to 5 years assign 'ASSOCIATE DATA SCIENTIST',
For an employee with the experience of 5 to 10 years assign 'SENIOR DATA SCIENTIST',
For an employee with the experience of 10 to 12 years assign 'LEAD DATA SCIENTIST',
For an employee with the experience of 12 to 16 years assign 'MANAGER'. */

SELECT 
emp_id,
first_name,
last_name,
role,
dept,
case 
	when exp <= 2
	then 'junior data scientist'
	when exp > 2 and exp <= 5 
	then 'associate data scientist'
	when exp > 5 and exp <= 10
	then 'senior data scientist'
	when exp > 10 and exp <= 12
	then 'lead data scientist'
	when exp > 12 and exp <= 16 
	then 'manager'
	else 'president'
end as exp_label
from
emp_record_table 
;

/* calculate bonus of all emps based on ratings and salaries 
 * (form 5% salary * emp_rating)
 */

select
emp_id,
first_name,
last_name,
role,
dept,
exp,
salary,
emp_rating,
(sum(0.05 * salary * emp_rating)) as bonus
from
emp_record_table
group by emp_id;

/* calculate average salary dist based on continent and country */ 

select 
country,
continent,
avg(salary)
from
emp_record_table 
group by continent, country 
order by continent, country;
























