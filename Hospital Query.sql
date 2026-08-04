SELECT * FROM Hospital;

--Level 1 (Basic SQL)--

--1.Find the total number of records in the table.
SELECT COUNT(*) AS Number_Of_Records FROM hospital;
--2.Find all patients whose medical expenses are greater than 50,000.
SELECT * FROM hospital WHERE medical_expenses>50000;
--3.Display only Hospital Name and Department.
SELECT hospital_name,department FROM hospital;
--4.Find all hospitals located in Chennai.
SELECT hospital_name FROM hospital WHERE location='Chennai';
--5.Find unique departments.
SELECT DISTINCT(department) FROM hospital;
--6.Find hospitals where the number of doctors is greater than 20.
SELECT hospital_name FROM hospital WHERE doctors_count>20;
--7.Sort hospitals by Medical Expenses in descending order.
SELECT hospital_name,medical_expenses FROM hospital
ORDER BY medical_expenses DESC;
--8.Find the minimum medical expense.
SELECT MIN(medical_expenses) AS MINIMUM_EXPENSES FROM hospital;
--9.Find the maximum medical expense.
SELECT MAX(medical_expenses) AS MAXMUM_EXPENSES FROM hospital;
--10.Find the average medical expense.
SELECT AVG(medical_expenses) AS AVG_EXPENSES FROM hospital;

--Level 2 (GROUP & HAVING)--

--1.Find the total patients treated by each hospital.
SELECT hospital_name,SUM(patients_count) AS Treated_patients FROM hospital
GROUP BY hospital_name;
--2.Find the average medical expense of each department.
SELECT department,AVG(medical_expenses) AS AVG_EXP FROM hospital
GROUP BY department;
--3.Find locations where total medical expenses exceed ₹100000.
SELECT location,SUM(medical_expenses) AS Total_EXP FROM hospital
GROUP BY location
HAVING sum(medical_expenses) > 100000;
--4.Find the department with the highest patient count.
SELECT department ,SUM(patients_count) AS COUNT_OF_PATIENT
FROM hospital
GROUP BY department
ORDER BY COUNT_OF_PATIENT DESC LIMIT 1;
--5.Count the number of hospitals in each location.
SELECT location, COUNT(hospital_NAME) AS NUMBER_OF_HOSPITAL FROM hospital
GROUP BY Location;
--6.Find the average number of doctors in each location.
SELECT location, AVG(doctors_count) AS AVG_DR FROM hospital
GROUP BY Location;
--7.Display hospitals having more than 500 patients.
SELECT HOSPITAL_NAME,PATIENTS_COUNT FROM HOSPITAL 
WHERE PATIENTS_COUNT>500;
--8.Find the hospital with the highest total medical expenses.
SELECT hospital_Name, SUM(MEDICAL_EXPENSEs) AS TOTAL_EXP FROM HOSPITAL
GROUP BY hospital_name
ORDER BY TOTAL_EXP DESC LIMIT 1;

SELECT * FROM HOSPITAL;

--Level 3 (Date Functions)

--1.Find the number of admissions in each year.
SELECT EXTRACT(YEAR FROM admission_date) AS year,
       COUNT(*) AS total_admissions
FROM hospital
GROUP BY EXTRACT(YEAR FROM admission_date)
ORDER BY year;
--2.Find the total medical expenses for each month.
SELECT SUM(medical_expenses),EXTRACT(MONTH FROM admission_date) AS month FROM hospital
GROUP BY month
ORDER BY month;
--3.Find all patients who stayed in the hospital for more than 10 days.
SELECT hospital_name,discharge_date-admission_date AS count_ FROM hospital
WHERE (discharge_date-admission_date)>10 ;
--4.Find the average patient stay (in days) for each hospital.
SELECT hospital_name,AVG(discharge_date-admission_date) AS count_AVG
FROM hospital
GROUP BY hospital_name;
--5.Find the month with the highest number of admissions.
SELECT EXTRACT(MONTH FROM admission_date) AS MONTH,count(admission_date) AS HIGH
FROM hospital
GROUP BY MONTH
ORDER BY HIGH DESC LIMIT 1;
--6.Display the admission date in the format DD-Mon-YYYY.
SELECT To_char(admission_date,'dd-mon-yyyy') from hospital;
--7.Find the total number of admissions on each admission date.
SELECT admission_date,COUNT(admission_date) AS ADMISSION FROM hospital
GROUP BY admission_date;
--8.Find the hospital that had the earliest admission date.
SELECT hospital_name, MIN(admission_date)AS earliest FROM hospital
GROUP BY hospital_name
ORDER BY earliest limit 1;
--9.Find the hospital that had the latest discharge date.
SELECT hospital_name, MAX(discharge_date)AS lastest FROM hospital
GROUP BY hospital_name
ORDER BY lastest desc limit 1;
--10.Find the average medical expenses for admissions made in each month.
SELECT avg(medical_expenses),EXTRACT(MONTH FROM admission_date) AS MONTH FROM hospital
GROUP BY MONTH
ORDER BY MONTH ;


--Level 4 (String Functions)
--1. Display all hospital names in uppercase.
SELECT UPPER(hospital_name) FROM hospital;
--2. Display all department names in lowercase.
SELECT LOWER(department) FROM hospital;
--3. Find the length of each hospital name.
SELECT LENGTH(hospital_name) FROM hospital;
--4. Display the first 5 characters of each hospital name.
SELECT LEFT(hospital_name,5) FROM hospital;
--5. Display the last 4 characters of each hospital name.
SELECT RIGHT(hospital_name,4) FROM hospital;
--6. Combine Hospital Name and Location into a single column named Hospital_Details.
SELECT CONCAT(hospital_name,' - ',location) AS Hospital_Details FROM hospital;
--7. Display hospital names in Proper Case (first letter of each word capitalized).
SELECT INITCAP(hospital_name) FROM hospital;
--8. Find hospitals whose names start with the letter A.
SELECT hospital_name FROM hospital
where hospital_name LIKE'A%';
--9. Find hospitals whose names end with Hospital.
SELECT hospital_name FROM hospital
WHERE hospital_name LIKE'%Hospital';
--10. Replace Chennai with Chennai City in the Location column (display only, don't update the table).
SELECT replace(location,'Chennai','Chennai City') FROM hospital;

--Level 5 – CASE WHEN 

'''1. Categorize medical expenses:
High → greater than 100000
Medium → between 50000 and 100000
Low → less than 50000'''

SELECT medical_expenses,
  CASE
    WHEN medical_expenses > 100000 THEN 'HIGH'
    WHEN medical_expenses >50000 AND medical_expenses < 100000 THEN 'MEDIUM'
    ELSE 'LOW'
  END
FROM hospital;



--2. Display Large Hospital if patients_count > 500; otherwise display Small Hospital.

SELECT patients_count,
 CASE
   WHEN patients_count >500 THEN 'LARGE HOSPITAL'
   ELSE 'SMALL HOSPITAL'
 END AS SIZE_OF_HOSPITAL
FROM hospital;

--3. Display Experienced Doctors if doctors_count >= 30; otherwise display Regular Doctors.

SELECT doctors_count,
CASE
 WHEN doctors_count>=30 THEN 'Experienced Doctors'
 ELSE 'Regular Doctors'
END AS DOCTORS
FROM hospital;

'''4. Categorize hospitals based on patient count:
1000+ → Very Busy
500–999 → Busy
Below 500 → Less Busy'''

SELECT patients_count,
CASE
 WHEN patients_count>=1000 THEN 'Very Busy'
 WHEN patients_count>500 AND patients_count<=999 THEN 'Busy'
 ELSE 'Less Busy'
END AS WORK_LOAD
FROM hospital;

--5. Display Expensive Treatment if medical_expenses > 75000; otherwise display Affordable Treatment.

SELECT medical_expenses,
CASE
 WHEN medical_expenses>75000 THEN 'Expensive Treatment'
 ELSE 'Affordable Treatment'
END AS Treatment_Budgets
FROM hospital;

--6. Show Long Stay if (discharge_date - admission_date) > 10; otherwise show Short Stay.

SELECT discharge_date - admission_date AS DAY_OF_STAY,
CASE
 WHEN discharge_date - admission_date >10 THEN 'Long Stay'
 ELSE 'Short Stay'
END AS STAY_STATUS
FROM hospital;

--7. Display South India if the location is Chennai or Bangalore; otherwise display Other Region.

SELECT location,
CASE
 WHEN Location='Chennai' or Location='Bangalore' THEN 'South India'
 ELSE 'Other Region'
END AS Region
FROM hospital;

'''8. Categorize departments:
Cardiology → Heart Care
Neurology → Brain Care
All others → General Care'''

SELECT department,
CASE
 WHEN department='Cardiology' THEN 'Heart Care'
 WHEN department='Neurology' THEN 'Brain Care'
 ELSE 'General Care'
END AS Department
FROM hospital;

--9. Display Top Hospital if the number of doctors is greater than 40; otherwise display Standard Hospital.

SELECT doctors_count,
CASE
 WHEN doctors_count > 40 THEN 'Top Hospital'
 ELSE 'Standard Hospital'
END AS Hospital
FROM hospital;

'''10. Create a column called Hospital_Status:
Patients > 1000 → Overloaded
Patients between 500 and 1000 → Moderate
Patients below 500 → Normal'''

SELECT Patients_count,
CASE
 WHEN Patients_count >1000 THEN 'Overloaded'
 WHEN Patients_count >500 AND Patients_count <=1000 THEN 'Moderate'
 ELSE 'Normal'
END AS Hospital_Status
FROM hospital;

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    hospital_id INT,
    specialization VARCHAR(100),
    salary DECIMAL(10,2),
    experience_years INT
);
INSERT INTO doctors
(doctor_id, doctor_name, hospital_id, specialization, salary, experience_years)
VALUES
(1, 'Dr. Arjun', 1, 'Cardiology', 120000, 12),
(2, 'Dr. Priya', 1, 'Neurology', 95000, 8),
(3, 'Dr. Karthik', 2, 'Orthopedics', 85000, 6),
(4, 'Dr. Meena', 2, 'Pediatrics', 78000, 5),
(5, 'Dr. Rahul', 3, 'Cardiology', 130000, 15),
(6, 'Dr. Sneha', 3, 'Dermatology', 70000, 4),
(7, 'Dr. Vijay', 4, 'General Medicine', 90000, 10),
(8, 'Dr. Anjali', 5, 'Neurology', 110000, 11),
(9, 'Dr. Akash', 6, 'ENT', 75000, 7),
(10, 'Dr. Divya', 7, 'Gynecology', 98000, 9),
(11, 'Dr. Naveen', 8, 'Cardiology', 125000, 13),
(12, 'Dr. Kavya', 9, 'Pediatrics', 82000, 6),
(13, 'Dr. Mohan', 10, 'Orthopedics', 88000, 8),
(14, 'Dr. Riya', 5, 'Dermatology', 72000, 5),
(15, 'Dr. Surya', 2, 'General Medicine', 91000, 9);
SELECT * FROM doctors;
SELECT * FROM hospital;
ALTER TABLE doctors RENAME COLUMN specialization TO department;

--Level 6 – JOINS (Easy to Hard)

--1. Display the hospital name and doctor name.
SELECT h.hospital_name,d.doctor_name
FROM hospital h
INNER JOIN
doctors d
ON h.department=d.department;

--2. Display the doctor name and specialization along with the hospital location.
SELECT d.doctor_name,h.department,h.location
FROM hospital h
INNER JOIN
doctors d
ON h.department=d.department;
--3. Display the hospital name, department, and doctor salary.
SELECT h.hospital_name,h.department,d.salary
FROM hospital h
INNER JOIN
doctors d
ON h.department=d.department;
--4. Display all hospitals along with their doctors.
SELECT h.hospital_name,d.doctor_name
FROM hospital h
LEFT JOIN
doctors d
ON h.department=d.department;
--5. Count the number of doctors in each hospital.
SELECT h.hospital_name,
       COUNT(d.doctor_name) AS total_doctors
FROM hospital h
LEFT JOIN doctors d
ON h.department = d.department
GROUP BY h.hospital_name;
--6. Find the average doctor salary for each hospital.
SELECT h.hospital_name,AVG(d.salary)
FROM hospital h
INNER JOIN 
doctors d
ON h.department=d.department
GROUP BY h.hospital_name;

--7. Find the hospital that has the highest number of doctors.

SELECT h.hospital_name,count(d.doctor_name) AS count_
FROM hospital h
INNER JOIN 
doctors d
ON h.department=d.department
GROUP BY h.hospital_name
ORDER BY count_ DESC
LIMIT 1;

--8. Display the names of doctors working in hospitals located in Chennai

SELECT d.doctor_name,h.hospital_name,h.location
FROM hospital h
INNER JOIN 
doctors d
ON h.department=d.department
WHERE h.location='Chennai';

--9. Find the doctor with the highest salary in each hospital.
SELECT d.doctor_name,d.salary,h.hospital_name
FROM doctors d
INNER JOIN 
hospital h
ON h.department=d.department
ORDER BY d.salary DESC
LIMIT 1;

--10. Display the hospital name, doctor name, specialization, salary, and location, sorted by doctor salary in descending order.

SELECT h.hospital_name,d.doctor_name,h.department,d.salary,h.location
FROM hospital h
INNER JOIN
doctors d
ON h.department=d.department
ORDER BY d.salary DESC;

--Level 7 Questions (Easy → Hard)

--1 Find hospitals whose medical expenses are greater than the average medical expenses.
SELECT *
FROM hospital
WHERE medical_expenses > 
(
  SELECT avg(medical_expenses)
  FROM hospital
 );

--2Find the doctor(s) whose salary is equal to the highest salary.
SELECT *
FROM doctors
WHERE salary >=
(
SELECT salary
from doctors
Order by salary Desc limit 1
);

SELECT * FROM doctors;
--3.Find hospitals where the number of doctors is greater than the average number of doctors.

SELECT *
FROM hospital
where doctors_count >=
(
 SELECT AVG(DOCTORs_count)
 FROM hospital
);

--4.Find the department(s) with the maximum patient count.

SELECT department
FROM hospital
WHERE patients_count =
(
SELECT MAX(patients_count)
FROM hospital
);

--5.Find doctors whose salary is less than the average salary.

SELECT doctor_name,salary
FROM doctors
WHERE Salary <
(SELECT AVG(salary)FROM doctors);
--6.Find hospitals whose patient count is greater than the maximum patient count in Chennai.

SELECT hospital_name
FROM hospital
WHERE patients_count >
(SELECT MAX(patients_count) FROM Hospital
WHERE location='Chennai');

--7.Find doctors who earn more than the average salary of Cardiology doctors.

SELECT doctor_name FROM doctors
WHERE salary >
(select avg(salary) from doctors
WHERE DEPARTMENT='Cardiology');

--8.Find hospitals with medical expenses higher than the minimum expense.

SELECT hospital_name FROM hospital
WHERE medical_expenses >
(SELECT min(medical_expenses) FROM hospital);

--9.Find the second-highest doctor salary.

SELECT doctor_name,salary FROM doctors
ORDER BY salary desc
LIMIT 1 OFFSET 1;

