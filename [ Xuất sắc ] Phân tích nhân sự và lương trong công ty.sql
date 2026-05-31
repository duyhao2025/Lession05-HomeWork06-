CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(100),
    dept_id INT REFERENCES departments(dept_id),
    salary NUMERIC(10,2),
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100),
    dept_id INT REFERENCES departments(dept_id)
);

INSERT INTO departments (dept_name)
VALUES
('IT'),
('Human Resources'),
('Finance'),
('Marketing');

INSERT INTO employees (emp_name, dept_id, salary, hire_date)
VALUES
('Nguyen Van A', 1, 20000000, '2023-01-10'),
('Tran Thi B', 1, 18000000, '2022-06-15'),
('Le Van C', 2, 14000000, '2021-03-20'),
('Pham Thi D', 3, 25000000, '2020-09-01'),
('Hoang Van E', 3, 22000000, '2022-11-05'),
('Vo Thi F', 4, 12000000, '2024-01-12');

INSERT INTO projects (project_name, dept_id)
VALUES
('E-Commerce System', 1),
('HR Management', 2),
('Financial Analysis', 3),
('Digital Marketing Campaign', 4);

SELECT
    e.emp_name AS "Ten nhan vien",
    d.dept_name AS "Phong ban",
    e.salary AS "Luong"
FROM employees e
INNER JOIN departments d
    ON e.dept_id = d.dept_id;

SELECT
    SUM(salary) AS total_salary_fund,
    AVG(salary) AS average_salary,
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary,
    COUNT(emp_id) AS employee_count
FROM employees;

SELECT
    d.dept_name,
    AVG(e.salary) AS average_salary
FROM departments d
INNER JOIN employees e
    ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name
HAVING AVG(e.salary) > 15000000;

SELECT
    p.project_name,
    d.dept_name,
    e.emp_name,
    e.salary
FROM projects p
INNER JOIN departments d
    ON p.dept_id = d.dept_id
INNER JOIN employees e
    ON d.dept_id = e.dept_id
ORDER BY p.project_name, e.emp_name;

SELECT
    e.emp_name,
    d.dept_name,
    e.salary
FROM employees e
INNER JOIN departments d
    ON e.dept_id = d.dept_id
WHERE e.salary IN (
    SELECT MAX(salary)
    FROM employees
    GROUP BY dept_id
)
ORDER BY d.dept_name;