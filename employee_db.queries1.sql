-- 8.Create a VIEW department_summary showing each department’s name, total employees, and average salary.

-- CREATE VIEW DEPARTMENT_SUMMARY AS
-- select departments.name as DEPARTMENT_NAME,
-- COUNT(EMPLOYEES.ID) AS TOTAL_EMPLOYEES,
-- AVG(EMPLOYEES.SALARY) AS AVG_SALARY
-- FROM DEPARTMENTS
-- LEFT JOIN EMPLOYEES ON DEPARTMENTS.ID=EMPLOYEES.DEPARTMENT_ID
-- GROUP BY DEPARTMENTS.NAME;

-- 9.Create a TRIGGER that automatically inserts into salary_log whenever an employee’s salary is updated.

-- create table salary_log(
-- id int auto_increment primary key,
-- employee_id int,
-- old_salary int,
-- updated_salary int,
-- changed_on timestamp default current_timestamp,
-- foreign key (employee_id) references employees(id)
-- );

-- delimiter $$
-- create trigger salary_change
-- after update on employees
-- for each row
-- begin
-- insert into salary_Log(employee_id,old_salary,updated_salary) values
-- (old.id,old.salary,new.salary);
-- end$$

-- delimiter ;

-- 10.write a procedure that takes a department name as input and lists all employees with their salaries and hire dates.

-- delimiter $$
-- create procedure info_about(
-- in p_department_name varchar(100)
-- )
-- begin
-- select employees.name ,
-- employees.salary ,
-- employees.hire_date
-- from EMPLOYEES
-- left join DEPARTMENTS on employees.department_id=departments.id
-- WHERE DEPARTMENTS.NAME=P_DEPARTMENT_NAME;
-- end$$
-- delimiter ;

-- CALL INFO_ABOUT('MARKETING')

-- 11.increase the salary of all employees in the “Engineering” department by 10% and log it in salary_log.

-- update employees
-- set salary= salary+ 0.1*salary where department_id=2;
-- select*from salary_log;

-- 12.Create a VIEW employee_performance that shows:employee name,department,attendance percentage,salary and whether they qualify for a “Bonus” (if attendance > 90%)

-- create view employee_performance as
-- select employees.name ,
-- departments.name as department_name,
-- employees.salary,
--  (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS attendance_percentage,
-- CASE 
--    WHEN (SUM(CASE WHEN attendance.status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) > 90 THEN 'Eligible for Bonus'
--   ELSE 'No Bonus'
-- END AS bonus_status
-- from employees
-- join  departments on departments.id=employees.department_id
-- join attendance on employees.id=attendance.employee_id
-- group by employees.id;




