CREATE DATABASE HospitalInfo;

CREATE TABLE Hospital_Data(
Hospital_Name VARCHAR(100),
Location VARCHAR(50),
Department VARCHAR(100),
Doctors_Count INT,
Patients_Count INT,
Admission_Date DATE,
Discharge_Date DATE,
Medical_Expenses NUMERIC (10,2)
)

SELECT * FROM Hospital_Data;

COPY Hospital_Data(Hospital_Name, Location, Department, Doctors_Count, Patients_Count, Admission_Date, Discharge_Date, Medical_Expenses)
FROM 'E:\project\Hospital_Data1.csv'
CSV HEADER

-------------------------------

--1. Total Number of Patients 
--o Write an SQL query to find the total number of patients across all hospitals. 
SELECT SUM(Patients_count) AS Total_Patients
FROM Hospital_Data;


--2. Average Number of Doctors per Hospital 
--o Retrieve the average count of doctors available in each hospital.
SELECT AVG(Doctors_count) AS Average_Doctors_Per_Hospital
FROM Hospital_Data;

--3. Top 3 Departments with the Highest Number of Patients 
--o Find the top 3 hospital departments that have the highest number of patients. 
SELECT Department,SUM(Patients_count) AS Total_Patients
FROM Hospital_Data
GROUP BY Department
ORDER BY Total_Patients DESC;

--4. Hospital with the Maximum Medical Expenses 
--o Identify the hospital that recorded the highest medical expenses. 
SELECT Hospital_Name, Medical_Expenses
FROM Hospital_Data
ORDER BY Medical_Expenses DESC
LIMIT 1;

--5. Daily Average Medical Expenses 
--o Calculate the average medical expenses per day for each hospital. 
SELECT Hospital_Name, AVG(Medical_Expenses) AS Avg_Daily_Medical_Expenses
FROM Hospital_Data
GROUP BY Hospital_Name;


--6. Longest Hospital Stay     --
--o Find the patient with the longest stay by calculating the difference between Discharge Date and Admission Date. 
SELECT Hospital_Name, Admission_Date, Discharge_Date,
(Discharge_Date - Admission_Date) AS Stay_Days
FROM Hospital_Data
ORDER BY Stay_Days DESC  --- According to using limit  Top 5,
LIMIT 5;


--7. Total Patients Treated Per City 
--o Count the total number of patients treated in each city. 
SELECT Location AS City, SUM(Patients_count) AS Total_Patients
FROM Hospital_Data
GROUP BY Location
ORDER BY Total_Patients DESC;


--8. Average Length of Stay Per Department    --
--o Calculate the average number of days patients spend in each department. 
SELECT Department, AVG(Discharge_Date - Admission_Date) AS Average_Length_Of_Stay
FROM Hospital_Data
GROUP BY Department
ORDER BY Department;


--9. Identify the Department with the Lowest Number of Patients 
--o Find the department with the least number of patients. 
SELECT Department, SUM(Patients_Count) AS Total_Patients
FROM Hospital_Data
GROUP BY Department
ORDER BY Total_Patients ASC;


--10. Monthly Medical Expenses Report 
--• Group the data by month and calculate the total medical expenses for each month.
SELECT
    TO_CHAR(Admission_Date, '2023-01') AS month,
    SUM(Medical_Expenses) AS total_medical_expenses
FROM Hospital_Data
GROUP BY TO_CHAR(Admission_Date, '2023-01')
ORDER BY month;
