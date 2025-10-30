
 ArbeitNow Jobs ETL Project

 Overview

This project demonstrates a complete ETL (Extract, Transform, Load) pipeline built in Python and MySQL using data from the ArbeitNow Jobs API.

The goal was to extract real job listings, clean and transform them in Python, and automatically load the final dataset into a MySQL database for analysis.



 Tech Stack
	•	Python
	•	Pandas
	•	JSON
	•	MySQL
	•	SQLAlchemy
	•	Jupyter Notebook or PyCharm




Job listings were pulled from the public ArbeitNow API and saved locally as a JSON file.
The raw JSON data was then read into Python for further processing.



Using Pandas, the nested JSON data was flattened, duplicates were removed, and missing values were handled.
The text fields were cleaned, timestamps converted into readable datetime formats, and only relevant columns were retained such as slug, company name, title, location, remote status, job types, tags, created date, and job description.


The transformed dataset was automatically loaded into a MySQL database.
A new database named arbeitnow_etl_db was created with a table called job_listings.
This table contains key job information including company name, job title, location, tags, job type, and creation date.



 Database Schema (job_listings)

Column Name
Description
slug
Unique job identifier
company_name
Name of the employer
title
Job title
location
Job location
remote
Indicates if the job is remote
job_types
Job type such as full-time or part-time
tags
Keywords or technologies related to the job
created_at
Date and time the job was posted
url
Link to the full job post
description
Detailed job information


 Example SQL Queries
	•	Retrieve total job postings per company
	•	List the latest remote job postings
	•	Find jobs created within the last 30 days
	•	Filter jobs by keyword or location
	•	Identify companies with multiple job openings



 30 SQL Practice Questions

A set of 30 SQL questions was created based on the loaded dataset to help practice querying, aggregation, filtering, joins, subqueries, and data analysis.

These questions cover key SQL concepts including window functions, group by, ordering, and filtering job data.



 Key Learnings
	•	Building a real ETL workflow from API to database.
	•	Cleaning and transforming JSON data using Pandas.
	•	Automating data loading into MySQL.
	•	Understanding schema design and data modeling.
	•	Practicing SQL with real-world datasets.



 Next Steps
	•	Automate daily API data refreshes.
	•	Schedule ETL runs using Airflow or Cron jobs.
	•	Visualize job market trends in Power BI or Tableau.
	•	Expand to multiple job APIs for broader insights.



 Author

Isaac Arthur
Data Engineering Enthusiast | Python & SQL Learner

Ghana

LinkedIn https://www.linkedin.com/in/isaackojoarthur/