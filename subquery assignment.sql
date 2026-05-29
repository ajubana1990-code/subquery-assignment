use companydb2;
select * from employee;
select avg(salary) from employee;

-- qus1 Retrieve the names of employees who earn more than the average salary of all employees.
SELECT name , salary
FROM employee
WHERE salary > (SELECT AVG(salary) FROM employee);

-- qus 2 Find the employees who belong to the department with the highest average salary.
select name ,salary from employee e
left join department d on e.dept_id= d.dept_id 
where salary >(SELECT AVG(salary) FROM employee)
order by salary desc limit 1;

-- qus3 List all employees who have made at least one sale.
select name from employee e
right join sales s on e.emp_id = s.emp_id;

-- qus4 Find the employee with the highest sale amount.
select e.name from employee e
inner join sales s on e.emp_id = s.emp_id
where sale_amt =(
select max(sale_amt) from sales as total_sales)
order by sale_amt desc limit 1;

-- qus5 Retrieve the names of employees whose salaries are higher than Shubham’s salary.
select name , salary from employee
where salary > 58000;


-- Intermediate Level
-- qus 1 Find employees who work in the same department as Abhishek.
select name , emp_id, dept_id from employee
where dept_id = 'D01';

-- QUS2 List departments that have at least one employee earning more than ₹60,000.
SELECT d.dept_id, d.dept_name from department d
left join employee e on d.dept_id = e.dept_id
where salary > 60000;

-- Find the department name of the employee who made the highest sale.
select e.name, d.dept_name, s.sale_amt
from employee e
inner join department d on e.dept_id= d.dept_id
inner join sales s on e.emp_id = s.emp_id 
order by sale_amt desc limit 1;

-- qus 4 Retrieve employees who have made sales greater than the average sale amount.
select e.name, e.emp_id, s.sale_amt from employee e
left join sales s on e.emp_id = s.emp_id
where sale_amt
>(select avg(sale_amt) from sales s);

-- qus 5 Find the total sales made by employees who earn more than the average salary
select sum(sale_amt) as total_sales from sales s 
inner join employee e on s.emp_id = s.emp_id
where salary
>(select avg(salary) from employee e);

-- Advanced Level
-- qus 1 Find employees who have not made any sales
select e.emp_id, e.name, s.sale_amt from employee e
inner join sales s on e.emp_id = s.emp_id
where sale_id is null;

-- qus2 List departments where the average salary is above ₹55,000.
select e.emp_id, e.salary,d.dept_name from employee e
left join department d on e.dept_id = d.dept_id
where salary> 55000;

-- qus3 Retrieve department names where the total sales exceed ₹10,000.
select e.emp_id,e.name,d.dept_name,s.sale_amt from employee e
left join department d on e.dept_id = d.dept_id
left join sales s on e.emp_id = s.emp_id
where sale_amt > 10000;

-- qus 4 Find the employee who has made the second-highest sale.
select e.name, e.emp_id, s.sale_amt from employee e
left join sales s on e.emp_id=s.emp_id
where sale_amt<
(select max(sale_amt) as max_sale from sales s);

-- qus 5 Retrieve the names of employees whose salary is greater than the highest sale amount recorded.
select e.name, e.salary from employee e
left join sales s on e.emp_id = s.emp_id
where salary >=
(select max(sale_amt) as maxsales from sales s);



