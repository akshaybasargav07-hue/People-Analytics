select * from cleaned_emp_data1;

-- 1.Which department has the highest employee attrition rate?
select department,count(*) as total_emp,
sum(case when attrition = 'Yes' then 1 else 0 end) as emp_left,
round(sum(case when attrition = 'Yes' then 1 else 0 end) * 100 / count(*),2) as attrition_rate
from cleaned_emp_data1
group by department
order by attrition_rate desc;

--2. Does overtime increase the chances of employee attrition?

SELECT 
    over_time,
    COUNT(*) AS total_employees,   
    SUM(CASE 
            WHEN attrition = 'Yes' THEN 1 
            ELSE 0 
        END) AS employees_left,        
    ROUND(
        (SUM(CASE 
                WHEN attrition = 'Yes' THEN 1 
                ELSE 0 
            END) * 100.0) / COUNT(*),
        2
    ) AS attrition_rate
FROM cleaned_emp_data1
GROUP BY over_time
ORDER BY attrition_rate DESC;


--3. What is the average monthly income across different job levels?
select job_level,avg(monthly_income) as avg_income from cleaned_emp_data1
group by job_level
order by avg_income desc;

--4. Which age group has the highest attrition count?
select age, sum(case when attrition = 'Yes' then 1 else 0 end) as emp_left from cleaned_emp_data1
group by age
order by emp_left desc;

--5. How does work-life balance impact employee attrition?
select work_life_balance,sum(case when attrition = 'Yes' then 1 else 0 end) as emp_left, 
count(*) as total_emp,
round(sum(case when attrition = 'Yes' then 1 else 0 end) * 100 / count(*) , 2) as per_attrition_rate
from cleaned_emp_data1
group by work_life_balance
order by per_attrition_rate desc;

--6. Which job roles have the highest and lowest job satisfaction levels?

SELECT 
    job_role,

    SUM(CASE 
            WHEN satisfaction_score = 4 THEN 1 
            ELSE 0 
        END) AS highest,

    SUM(CASE 
            WHEN satisfaction_score = 1 THEN 1 
            ELSE 0 
        END) AS lowest

FROM
(
    SELECT 
        job_role,
        job_satisfaction,

        CASE
            WHEN job_satisfaction = 'Low' THEN 1
            WHEN job_satisfaction = 'Medium' THEN 2
            WHEN job_satisfaction = 'High' THEN 3
            WHEN job_satisfaction = 'Very High' THEN 4
        END AS satisfaction_score

    FROM cleaned_emp_data1
) a

GROUP BY job_role

ORDER BY highest DESC, lowest DESC;


--7. What is the relationship between years at company and employee attrition?

SELECT 
    years_at_company,
    
    COUNT(*) AS total_employees,

    SUM(CASE 
            WHEN attrition = 'Yes' THEN 1 
            ELSE 0 
        END) AS employees_left,

    ROUND(
        (SUM(CASE 
                WHEN attrition = 'Yes' THEN 1 
                ELSE 0 
            END) * 100.0) / COUNT(*),
        2
    ) AS attrition_rate

FROM cleaned_emp_data1

GROUP BY years_at_company

ORDER BY years_at_company;

--8. Which employees receive the highest salary hikes based on performance rating?
select percent_salary_hike,performance_rating from cleaned_emp_data1 
group by performance_rating,percent_salary_hike
order by percent_salary_hike desc



--9. How does environment satisfaction vary across departments?

SELECT 
    department, 
    
    COUNT(*) AS total_emp,

    SUM(CASE 
            WHEN environment_satisfaction = 'Low' THEN 1 
            ELSE 0 
        END) AS lows,

    SUM(CASE 
            WHEN environment_satisfaction = 'Medium' THEN 1 
            ELSE 0 
        END) AS mediums,

    SUM(CASE 
            WHEN environment_satisfaction = 'High' THEN 1 
            ELSE 0 
        END) AS highs,

    SUM(CASE 
            WHEN environment_satisfaction = 'Very High' THEN 1 
            ELSE 0 
        END) AS very_high,

    ROUND(
        SUM(CASE 
                WHEN environment_satisfaction = 'Low' THEN 1 
                ELSE 0 
            END) * 100.0 / COUNT(*), 2
    ) AS low_level,

    ROUND(
        SUM(CASE 
                WHEN environment_satisfaction = 'Medium' THEN 1 
                ELSE 0 
            END) * 100.0 / COUNT(*), 2
    ) AS medium_level,

    ROUND(
        SUM(CASE 
                WHEN environment_satisfaction = 'High' THEN 1 
                ELSE 0 
            END) * 100.0 / COUNT(*), 2
    ) AS high_level,

    ROUND(
        SUM(CASE 
                WHEN environment_satisfaction = 'Very High' THEN 1 
                ELSE 0 
            END) * 100.0 / COUNT(*), 2
    ) AS very_high_level

FROM cleaned_emp_data1

GROUP BY department;

--10. Which marital status category shows the highest attrition rate?

SELECT 
    marital_status,

    COUNT(*) AS total_emp,

    SUM(CASE 
            WHEN attrition = 'Yes' THEN 1 
            ELSE 0 
        END) AS left_emp,

    ROUND(
        SUM(CASE 
                WHEN attrition = 'Yes' THEN 1 
                ELSE 0 
            END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate

FROM cleaned_emp_data1

GROUP BY marital_status

ORDER BY attrition_rate DESC;


--11. What is the average monthly income by education level?
select avg(monthly_income) as avg_income , education from cleaned_emp_data1
group by education
order by avg_income desc;

--12. Which employees have worked in the highest number of companies before joining?

SELECT 
    employee_number,
    job_role,
    department,
    num_companies_worked

FROM cleaned_emp_data1

WHERE num_companies_worked = (
    SELECT MAX(num_companies_worked)
    FROM cleaned_emp_data1
);

--13. How does business travel frequency affect work-life balance?

SELECT 
    business_travel,

    COUNT(*) AS total_employees,

    SUM(CASE 
            WHEN work_life_balance = 'Bad' THEN 1 
            ELSE 0 
        END) AS bad_balance,

    SUM(CASE 
            WHEN work_life_balance = 'Good' THEN 1 
            ELSE 0 
        END) AS good_balance,

    SUM(CASE 
            WHEN work_life_balance = 'Better' THEN 1 
            ELSE 0 
        END) AS better_balance,

    SUM(CASE 
            WHEN work_life_balance = 'Best' THEN 1 
            ELSE 0 
        END) AS best_balance,

    ROUND(
        SUM(CASE 
                WHEN work_life_balance = 'Bad' THEN 1 
                ELSE 0 
            END) * 100.0 / COUNT(*), 2
    ) AS bad_balance_percent,

    ROUND(
        SUM(CASE 
                WHEN work_life_balance = 'Best' THEN 1 
                ELSE 0 
            END) * 100.0 / COUNT(*), 2
    ) AS best_balance_percent

FROM cleaned_emp_data1

GROUP BY business_travel

ORDER BY bad_balance_percent DESC;

--14. Which managers retain employees for the longest duration?

select employee_number,years_with_curr_manager from cleaned_emp_data1
where years_with_curr_manager = (select max(years_with_curr_manager) from cleaned_emp_data1)

--15. What is the correlation between total working years and job level?

SELECT 
    job_level,

    COUNT(*) AS total_employees,

    ROUND(AVG(total_working_years), 2) AS avg_total_working_years,

    MIN(total_working_years) AS min_working_years,

    MAX(total_working_years) AS max_working_years

FROM cleaned_emp_data1

GROUP BY job_level

ORDER BY job_level;
