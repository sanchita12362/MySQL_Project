SELECT *
FROM Doctors
WHERE specialization='Cardiology';

#GROUP BY
SELECT
doctor_id,
COUNT(*) AS TotalAppointments
FROM Appointments
GROUP BY doctor_id;

#WINDOWS FUNCTIONS RANK()
SELECT doctor_name,
experience,
RANK() OVER(ORDER BY experience DESC) AS Rank_No
FROM Doctors;

#DENSE RANK()
SELECT doctor_name,
experience,
DENSE_RANK() OVER(ORDER BY experience DESC) AS Rank_No
FROM Doctors; 

#LEAD
SELECT patient_id,
first_name,
age,
LEAD(age) OVER(ORDER BY age) AS Next_Age
FROM Patients;

#LAG 
SELECT patient_id,
first_name,
age,
LAG(age) OVER(ORDER BY age) AS Previous_Age
FROM Patients;