SHOW DATABASES;
show tables;
use project_job_market_analysis;
show tables;
desc Market;
select * from Market;
select count(*) as total_rows from Market;
select * from Market
limit 15;
show columns from Market;
select count(*) as total_records,
count(distinct Job_Title) as unique_job_titles from Market;

-- checked null values
select count(*) as total_records,
sum('Job_Title' is null) as Missing_job_titles,
sum('Salary_Estimate' is null) as Missing_Salary_Estimate,
sum('FIELD4' is null) as Missing_FIELD4,
sum('Rating' is null) as Missing_Rating,
sum('Company_Name' is null) as Missing_Company_Name,
sum('Location' is null) as Location,
sum('Headquarters' is null) as Missing_Headquarters,
sum('Size' is null) as Missing_Size,
sum('Founded' is null) as Missing_Founded,
sum('Type_of_ownership' is null) as Missing_Type_of_ownership,
sum('Industry' is null) as Missing_Industry,
sum('Sector' is null) as Missing_Sector,
sum('Revenue' is null) as Missing_Revenue,
sum('Competitors' is null) as Missing_Competitors,
sum('Hourly' is null) as Missing_Hourly,
sum('Employer_provided' is null) as Missing_Employer_provided,
sum('Lower_Salary' is null) as Missing_Lower_Salary,
sum('Upper_Salary' is null) as Missing_Upper_Salary,
sum('Avg_SalaryK' is null) as Missing_Avg_SalaryK,
sum('company_txt' is null) as Missing_company_txt,
sum('Job_Location' is null) as Missing_Job_Location,
sum('Age' is null) as Missing_Age,
sum('Python' is null) as Missing_Python,
sum('spark' is null) as Missing_spark,
sum('aws' is null) as Missing_aws,
sum('excel' is null) as Missing_excel,
sum('sql_' is null) as Missing_sql_,
sum('sas' is null) as Missing_sas,
sum('keras' is null) as Missing_keras,
sum('pytorch' is null) as Missing_pytorch,
sum('scikit' is null) as Missing_scikit,
sum('tensor' is null) as Missing_tensor,
sum('hadoop' is null) as Missing_hadoop,
sum('tableau' is null) as Missing_tableau,
sum('bi' is null) as Missing_bi,
sum('flink' is null) as Missing_flink,
sum('mongo' is null) as Missing_mongo,
sum('google_an' is null) as Missing_google_an,
sum('job_title_sim' is null) as Missing_job_title_sim,
sum('seniority_by_title' is null) as Missing_seniority_by_title,
sum('Degree' is null) as Missing_Degree
from Market;

select * from Market
limit 15;
select count(*) as total_records;

select * from Market
limit 10;

-- checked the missing values
select count(*) as total_records,
sum('Job_Title' = -1 ) as Missing_founded,
sum('Salary_Estimate' = -1 ) as Missing_founded,
sum('FIELD4' = -1 ) as Missing_founded,
sum('Rating' = -1 ) as Missing_founded,
sum('Company_Name' = -1 ) as Missing_founded,
sum('Location' = -1 ) as Missing_founded,
sum('Headquarters' = -1 ) as Missing_founded,
sum('Size' = -1 ) as Missing_founded,
sum('Founded' = -1 ) as Missing_founded,
sum('Type_of_ownership' = -1 ) as Missing_founded,
sum('Industry' = -1 ) as Missing_founded,
sum('Sector' = -1 ) as Missing_founded,
sum('Revenue' = -1 ) as Missing_founded,
sum('Competitors' = -1 ) as Missing_founded,
sum('Hourly' = -1 ) as Missing_founded,
sum('Employer_provided' = -1 ) as Missing_founded,
sum('Lower_Salary' = -1 ) as Missing_founded,
sum('Upper_Salary' = -1 ) as Missing_founded,
sum('Avg_SalaryK' = -1 ) as Missing_founded,
sum('company_txt' = -1 ) as Missing_founded,
sum('Job_Location' = -1 ) as Missing_founded,
sum('Age' = -1 ) as Missing_founded,
sum('Python' = -1 ) as Missing_founded,
sum('spark' = -1 ) as Missing_founded,
sum('aws' = -1 ) as Missing_founded,
sum('excel' = -1 ) as Missing_founded,
sum('sql_' = -1 ) as Missing_founded,
sum('sas' = -1 ) as Missing_founded,
sum('keras' = -1 ) as Missing_founded,
sum('pytorch' = -1 ) as Missing_founded,
sum('scikit' = -1 ) as Missing_founded,
sum('tensor' = -1 ) as Missing_founded,
sum('hadoop' = -1 ) as Missing_founded,
sum('tableau' = -1 ) as Missing_founded,
sum('bi' = -1 ) as Missing_founded,
sum('flink' = -1 ) as Missing_founded,
sum('mongo' = -1 ) as Missing_founded,
sum('google_an' = -1 ) as Missing_founded,
sum('job_title_sim' = -1 ) as Missing_founded,
sum('seniority_by_title' = -1 ) as Missing_founded,
sum('Degree' = -1 ) as Missing_founded
from Market;

select * from Market;

-- 	States the Most Number of Jobs
select Location,
count(Location) as Most_Jobs
from Market
group by Location
order by Most_Jobs desc;
 
 -- Average Minimal and Maximal Salaries in Different States
select Location,
avg(`Lower_Salary`) as Average_Min_Salary,
avg(`Upper_Salary`) as Average_Max_Salary
from Market
group by Location
order by Average_Min_Salary desc;

--  Average Salary in Different States
select Location,
avg(`Avg_SalaryK`) as Average_Salary
from Market
group by Location
order by Average_Salary desc;

-- Top 5 Industries with Maximum Number of Data Science Related Job Postings.
select * from Market;
select Industry, Job_Title from Market;

select Job_Title,
count(*) as Total_Jobs from Market
where
`Job_Title` like '%Data Scientist%'
or `Job_Title` like '%Data Analyst%'
or `Job_Title` like '%Data Engineer%'
or `Job_Title` like '%Machine Learning%'
or `Job_Title` like '%Data Science%'
or `Job_Title` like '%Business Intelligence%'
group by Job_Title
order by Total_Jobs desc
limit 5;

select Industry,
count(*) as Total_Jobs from Market
where `Job_Title` like '%Data Scientist%'
group by Industry
order by Total_Jobs desc
limit 5;

-- Companies with Maximum Number of Job Openings
select Company_Name,
count(*) as Job_openings
from Market
group by Company_Name
order by Job_openings desc;

-- Salary of Job Titles with Most Number of Jobs
select Job_Title,
count(*) as Total_Jobs,
avg(`Avg_SalaryK`) as Average_Salary
from Market
group by Job_Title
order by Total_Jobs desc;

-- Skills Required by Companies for Each Job Title
describe Market;

select Job_Title,
SUM(Python) as Python_Jobs,
SUM(spark) as spark_Jobs,
SUM(aws) as aws_Jobs,
SUM(excel) as excel_Jobs,
SUM(sql_) as sql__Jobs,
SUM(sas) as sas_Jobs,
SUM(keras) as keras_Jobs,
SUM(pytorch) as pytorch_Jobs,
SUM(scikit) as scikit_Jobs,
SUM(tensor) as tensor_Jobs,
SUM(hadoop) as hadoop,
SUM(tableau) as tableau,
SUM(bi) as bi,
SUM(flink) as flink,
SUM(mongo) as mongo,
SUM(google_an) as google_an
from Market
group by Job_Title
order by Job_Title;

-- Relation between Average Salary and Education
select Degree,Avg_SalaryK from Market;

select Degree,
count(*) as Total_Jobs,
avg(`Avg_SalaryK`) as Average_Salary
from Market
where Degree in ('M', 'P','na')
group by Degree
order by Average_Salary desc;

describe Market;
-- Job Posting Analysis
-- Total number of job postings
select count(*) as Total_Job_Postings
from Market;
-- Unique job titles
select count(distinct Job_Title) as Unique_Job_Titles
from Market;
-- Job postings by location
select Location, count(*) as Total_Jobs
from Market
group by Location
order by Total_Jobs desc;

-- Job postings by age category
select Age, count(*) as Total_Jobs
from Market
group by Age desc
order by Total_Jobs desc;

-- Average , Minmum and Maximum Salary
select
avg(Avg_SalaryK) as Average_Salary,
min(Lower_Salary) as Minimum_Salary,
max(Upper_Salary) as Maximum_Salary
from Market;

-- Average Salary difference between Job titles,Industry,Location
select
Job_Title,Industry,Location,
round(avg(Avg_SalaryK), 2) as Average_Salary
from Market
group by Job_Title,Industry,Location
order by Average_Salary desc;

-- Salary based on company revenue
select Revenue,
round(avg(Avg_SalaryK), 2) as Avg_Salary
from Market
group by Revenue
order by Avg_Salary  desc;

-- Companies with the highest ratings
select Company_Name,
round(avg(Rating), 2) as high_Rating
from Market
where Rating >= 0
group by Company_Name
order by high_Rating desc
limit 10;

select Lower_Salary,Upper_Salary,Avg_SalaryK from Market;

-- Job openings by education qualification
select Degree,
count(*) as Job_openings
from Market
group by Degree
order by Job_openings desc;

 
-- Most demanded job title categories
-- Identifies which job categories dominate the job market
select job_title_sim,
count(*) as Total_Openings
from Market
group by job_title_sim
order by Total_Openings desc;

-- Job openings for seniority
select seniority_by_title,
count(*) as Total_Openings
from Market
group by seniority_by_title
order by Total_Openings desc;

-- Highest-paying job title categories
select job_title_sim,
count(*) as Total_Jobs,
round(avg(Avg_SalaryK), 2) as Average_Salary
from Market
where Avg_SalaryK > 0
group by job_title_sim
order by Average_Salary desc;

-- Salary comparison by seniority
select seniority_by_title,
count(*) as Total_Jobs,
round(avg(Avg_SalaryK), 2) as Average_Salary
from Market
where Avg_SalaryK > 0
group by seniority_by_title
order by Average_Salary desc;

-- Salary comparison by education
select Degree,
count(*) as Total_Jobs,
round(avg(Avg_SalaryK), 2) as Average_Salary
from Market
where Avg_SalaryK > 0
group by Degree
order by Average_Salary desc;

-- Salary comparison by company size
select Size,
count(*) as Total_Jobs,
roung(avg(Avg_SalaryK), 2) as Average_Salary
from Market
where Avg_SalaryK > 0
group by Size
order by Average_Salary desc;

-- Companies with the highest average ratings
select Company_Name,
round(avg(Rating), 2) as Average_Rating,
count(*) as Total_Postings
from Market
where Rating > 0
group by Company_Name
having count(*) >= 2
order by Average_Rating desc;

-- Companies offering the highest average salaries
select Company_Name,
count(*) as Total_Jobs,
round(avg(Avg_SalaryK), 2) as Average_Salary
from Market
where Avg_SalaryK > 0
group by Company_Name
having count(*) >= 2
order by Average_Salary desc
limit 10;

-- Job openings by industry
select Industry,
count(*) as Total_Openings
from Market
group by Industry
order by Total_Openings desc;

-- Which industries offer the highest average salaries?
select Industry,
count(*) as Total_Jobs,
round(avg(Avg_SalaryK), 2) as Average_Salary
from Market
where Avg_SalaryK > 0
group by Industry
having COUNT(*) >= 5
order by Average_Salary desc;

-- Which technical skills are most frequently required by employers?
select 'Python' as Skill, sum(Python) as Job_Count from Market
union all
select 'SQL', sum(sql_) from Market
union all
select 'AWS', sum(aws) from Market
union all
select 'Excel', sum(excel) from Market
union all
select 'Spark', sum(spark) from Market
union all
select 'SAS', sum(sas) from Market
union all
select 'Tableau', sum(tableau) from Market
union all
select 'Power BI', sum(bi) from Market
union all
select 'PyTorch', sum(pytorch) from Market
union all
select 'Keras', sum(keras) from Market
union all
select 'Scikit-Learn', sum(scikit) from Market
union all
select 'TensorFlow', sum(tensor) from Market
union all
select 'Hadoop', sum(hadoop) from Market
union all
select 'MongoDB', sum(mongo) from Market
union all
select 'Flink', sum(flink) from Market
union all
select 'Google Analytics', sum(google_an) from Market
order by Job_Count desc;

-- Average salary based on Python and SQL skills
select case
when Python = 1 and sql_ = 1 then 'Python + SQL'
when Python = 1 then 'Python Only'
when sql_ = 1 then 'SQL Only'
else 'Neither'
end as Skill_Category,
count(*) as Total_Jobs,
round(avg(Avg_SalaryK), 2) as Average_Salary
from Market
where Avg_SalaryK > 0
group by Skill_Category
order by Average_Salary desc;

-- How many job postings require multiple technical skills?
select count(*) as Multi_Skill_Jobs
from Market
where
    Python + spark + aws + excel + sql_ +
    sas + keras + pytorch + scikit + tensor +
    hadoop + tableau + bi + flink + mongo +
    google_an >= 3;
-- What educational qualifications are required for different experience levels?
select seniority_by_title,
Degree,
count(*) as Total_Jobs
from Market
group by seniority_by_title, Degree
order by Total_Jobs desc;

-- How do education and experience together influence salary?
select Degree,seniority_by_title,
count(*) as Total_Jobs,
round(avg(Avg_SalaryK), 2) as Average_Salary
from Market
where Avg_SalaryK > 0
group by Degree, seniority_by_title
order by Average_Salary desc;

-- Do older companies offer better compensation than newer companies?
select case
when Founded = -1 then 'Unknown'
when 2026 - Founded <= 10 then '0-10 Years'
when 2026 - Founded <= 25 then '11-25 Years'
when 2026 - Founded <= 50 then '26-50 Years'
else 'Above 50 Years'
end as Company_Age,
count(*) as Total_Jobs,
round(avg(Avg_SalaryK), 2) as Average_Salary
from Market
where Avg_SalaryK > 0
group by Company_Age
order by Average_Salary desc;
 
 -- How do hourly and non-hourly job postings differ in salary?
select Hourly,
count(*) as Total_Jobs,
round(avg(Avg_SalaryK), 2) as Average_Salary
from Market
where Avg_SalaryK > 0
group by Hourly;

select Employer_provided from Market;
select job_title_sim from Market;