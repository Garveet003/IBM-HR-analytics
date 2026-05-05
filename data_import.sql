use hr_analytics;
select * from hr_data;

-- create table dim_employee (
-- employee_key int auto_increment primary key ,
-- employee_number int,
-- age int,
-- gender varchar(10),
-- marital_status varchar(50),
-- business_travel varchar(50),
-- distance_from_home int
-- );

-- insert into dim_employee 
-- ( employee_number, age, gender, marital_status, business_travel, distance_from_home)
-- select distinct 
-- EmployeeNumber,
-- Age,
-- Gender,
-- MaritalStatus,
-- BusinessTravel,
-- DistanceFromHome
-- from hr_data;
-- select * from dim_employee;

-- create table dim_department (
-- department_key  int auto_increment primary key,
-- department_name varchar(50)
-- );

-- create table dim_education(
-- education_key int auto_increment primary key,
-- education_level int,
-- education_field varchar(50)
-- );
-- insert into dim_education (education_level,education_field)
-- select distinct education , educationfield
-- from hr_data;

-- create table dim_job (
-- job_id int auto_increment primary key,
-- Job_role varchar(50),
-- job_level int,
-- job_involvement int);

-- insert into dim_job(job_role,job_level,job_involvement)
-- select distinct jobrole,joblevel,jobinvolvement
-- from hr_data;

-- create table dim_date (
-- date_key int auto_increment primary key,
-- year int,
-- month int,
-- quarter int);

-- CREATE TABLE fact_employee (
-- fact_id INT AUTO_INCREMENT PRIMARY KEY,
-- employee_key INT,
-- department_key INT,
-- education_key INT,
-- job_key INT,
-- attrition VARCHAR(10),
-- monthly_income INT,
-- daily_rate INT,
-- hourly_rate INT,
-- monthly_rate INT,
-- percent_salary_hike INT,
-- stock_option_level INT,
-- total_working_years INT,
-- training_times_last_year INT,
-- years_at_company INT,
-- years_in_current_role INT,
-- years_with_curr_manager INT,
-- FOREIGN KEY (employee_key) REFERENCES dim_employee(employee_key),
-- FOREIGN KEY (department_key) REFERENCES dim_department(department_key),
-- FOREIGN KEY (education_key) REFERENCES dim_education(education_key),
-- FOREIGN KEY (job_key) REFERENCES dim_job(job_key)
-- );

-- insert into fact_employee (
-- employee_key,department_key,education_key,job_key,
-- attrition,monthly_income,daily_rate,
-- hourly_rate,
--  monthly_rate,percent_salary_hike,
-- stock_option_level,
-- total_working_years,
-- training_times_last_year,
-- years_at_company,
-- years_in_current_role,
-- years_with_curr_manager)
-- select 
-- de.employee_key,
-- dd.department_key,
-- ded.education_key,
-- dj.job_key,
-- s.attrition,
-- s.monthlyincome,
-- s.dailyrate,
-- s.hourlyrate,
-- s.monthlyrate,
-- s.percentsalaryhike,
-- s.stockoptionlevel,
-- s.totalworkingyears,
-- s.trainingtimeslastyear,
-- s.yearsatcompany,
-- s.yearsincurrentrole,
-- s.yearswithcurrmanager
-- from hr_data s 
-- join dim_employee de on s.employeenumber=de.employee_number
-- join dim_department dd on s.department=dd.department_name
-- join dim_education ded on s.education=ded.education_level and s.educationfield=ded.education_field
-- join dim_job dj on s.jobrole=dj.job_role;








