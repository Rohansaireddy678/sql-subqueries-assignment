create table employees (
	emp_id int auto_increment primary key,
  	emp_name varchar(50),
  	department_id int,
  	salary int
);

create table department (
	dept_id int primary key,
  	dept_name varchar(50),
  	location varchar(50)
);

create table sales (
	sale_id int primary key,
  	emp_id int,
  	sale_amount int,
  	sale_date date
);

insert into employees (emp_id,emp_name,dept_id,salary)
values (101,'abhisek',D01,62000),
		(102,'shubham',D01,58000),
        (103,'priya',D02,67000),
        (104,'rohit',D02,64000),
        (105,'neha',D03,72000),
        (106,'aman',D03,55000),
        (107,'ravi',D04,60000),
        (108,'sneha',D04,75000),
        (109,'kiran',D05,70000),
        (110,'tanuja',D05,65000);
       
 insert into department (dept_id,dept_name,location)
 values (D01,'sales','mumbai'),
 		(D02,'marketing','delhi'),
        (D03,'finance','pune'),
        (D04,'HR','bengaluru'),
        (D05,'IT','hyderabad');
        
 insert into sales (sale_id,emp_id,sale_amount,sale_date)
 values (201,101,4500,2025-01-05),
 		(202,102,7800,2025-01-10),
        (203,103,6700,2025-01-14),
        (204,104,12000,2025-01-20),
        (205,105,9800,2025-02-02),
        (206,106,10500,2025-02-05),
        (207,107,3200,2025-02-09),
        (208,108,5100,2025-02-15),
        (209,109,3900,2025-02-20),
        (210,110,7200,2025-03-01);

-- Q 1}
select name
from employees
where salary > (select avg(salary)
                from employees
                group by name
				having salary > 69800 );

-- Q 2}
 select department.dept_name, employees.emp_name, employees.salary
from employees join department
on employees.dept_id = department.dept_id
where employees.dept_id = (  select dept_id
                           from employees	
                           group by dept_id					
                           order by avg(salary) desc
) ;

-- Q 3}
select distinct employees.emp_name
from employees inner join sales
on employees.emp_id = sales.emp_id

--  Q 4}
select employees.emp_name, sales.sale_amount as highest_sale
from employees inner join sales
on employees.emp_id = sales.emp_id
group by employees.emp_name
order by highest_sale desc
limit 1;

-- Q 5}
select emp_name, salary
from employees
where salary > (
  	select salary
  from employees
  where emp_name = 'shubham'
 );

-- Q 6]
select dept_id, emp_name
from employees
where dept_id = ( select dept_id
                            from employees
							where emp_name = 'abhisek' );
			
-- Q 7}
select employees.emp_name, department.dept_name, employees.salary
from employees inner join department
on department.dept_id = employees.dept_id
where employees.salary > 60000;

-- Q 8}
select sales.sale_amount,  employees.emp_name, department.dept_name
from sales inner join employees
on sales.emp_id = employees.emp_id
inner join department
on employees.dept_id = department.dept_id
order by sale_amount desc
limit 1;

-- Q 9}
SELECT DISTINCT   employees.emp_name, 
FROM  employees
INNER JOIN  sales ON employees.emp_id = sales.emp_id
WHERE  sales.sale_amount > (
        SELECT    AVG(sale_amount)
        FROM    sales
    );
    
-- Q 10}
SELECT   sum(sales.sale_amount) as totalsales
FROM  sales
INNER JOIN employees ON  sales.emp_id = employees.emp_id
WHERE  employees.salary > (
        SELECT   AVG(salary)
        FROM  employees
    );
    
-- Q 11}
select employees.emp_name
from employees left join sales
on employees.emp_id = sales.emp_id
where sales.sale_id is null;

-- Q 12}
SELECT   department.dept_name, AVG(employees.salary) AS AverageSalary
FROM  employees
INNER JOIN  department 
ON employees.dept_id = department.dept_id
GROUP BY  department.dept_name
HAVING  AVG(employees.salary) > 55000;

-- Q 13}
SELECT  department.dept_name,  SUM(sales.sale_amount) AS TotalDepartmentSales
FROM  department
INNER JOIN employees 
ON department.dept_id = employees.dept_id
INNER JOIN  sales 
ON employees.emp_id = sales.emp_id
GROUP BY department.dept_name
HAVING SUM(sales.sale_amount) > 10000;

-- Q 14}
SELECT  employees.emp_name, sales.sale_amount
FROM employees
INNER JOIN  sales ON employees.emp_id = sales.emp_id
ORDER BY sales.sale_amount DESC
LIMIT 1 OFFSET 1;

-- Q 15}
SELECT  emp_name,  salary
FROM  employees
WHERE  salary > (      
        SELECT   MAX(sale_amount)
        FROM  sales
    );



