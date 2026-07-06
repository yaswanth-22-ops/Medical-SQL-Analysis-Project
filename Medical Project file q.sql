select first_name, last_name , gender 
from patients
where gender = 'M' ;

select first_name , last_name
from patients
where allergies is null;

select first_name
from patients
where first_name like 'C%'; 	

select first_name, last_name
from patients
where weight between 100 and 120;

UPDATE patients
SET allergies = 'NKA'
WHERE allergies = '' OR allergies IS NULL;

select concat(first_name, ' ' ,last_name) as full_name
from patients;

select  p.first_name,
		p.last_name,
        pr.province_name
from patients p
join province_names pr 
on p.province_id = pr.province_id;

select count(*) as total_patients
from patients
where year (birth_date) = 2010;

select first_name , last_name , height
from patients
where height =(select max(height)
                from patients);

select *
from patients
where patient_id in (1,45,534,879,1000 );

select  count(*) 
from admissions;

select *
from admissions
where admission_date = discharge_date;

select count(*) as total_admissions
from admissions
where patient_id = 579;

select distinct city
from patients
where province_id = 'NS';

select first_name, last_name, birth_date 
from patients
where height >160
and weight >70;

select distinct year(birth_date) as birth_year	
from patients
order by birth_year asc;

select first_name 
from patients
group by first_name
having count(first_name) = 1;

select patient_id, first_name 
from patients 
where first_name like 's%s'
and length(first_name) >=6;

select  p.patient_id,
		p.first_name,
        p.last_name
from patients p
join admissions a 
on p.patient_id = a.patient_id
where a.diagnosis = 'dementia';

select first_name
from patients
order by length(first_name), first_name;

select 
		sum(case when gender = 'M' then 1 else 0 end ) as male_patients,
        sum(case when gender = 'F' then 1 else 0 end ) as female_patients
from patients;

select 
		count(case when gender = 'M' then 1 end ) as male_patients,
        count(case when gender = 'F' then 1 end ) as female_patients
from patients;

select patient_id, diagnosis
from admissions
group by patient_id, diagnosis 
having count(*) > 1 ;

select city, count(*) as total_patients
from patients
group by city 
order by total_patients desc, city ASC;

select first_name, last_name, 'patient' as role 
from patients
union
select first_name, last_name, 'doctor' as role
from doctors;

select allergies, count(*) as popularity
from patients
where allergies is not null 
group by allergies 
order by popularity desc ;

select first_name,
		last_name,
        birth_date
from patients
where birth_date between '1970-01-01' and '1979-12-31'
order by birth_date asc;

select concat(upper(last_name), ',', lower(first_name)) as full_name
from patients
order by first_name desc ;

SELECT province_id,
       SUM(height) AS total_height
FROM patients
GROUP BY province_id
HAVING SUM(height) >= 7000;

select max(weight) - min(weight) as weight_difference
from patients
where last_name = 'maroni';

select day(admission_date) as day_of_month,
		count(*) as total_admissions
from admissions 
group by (admission_date)
order by total_admissions desc; 

SELECT FLOOR(weight / 10) * 10 AS weight_group, COUNT(*) AS total_patients
FROM patients
GROUP BY weight_group
ORDER BY weight_group DESC;

SELECT patient_id,
       weight,
       height,
       CASE WHEN weight / POWER(height / 100, 2) >= 30 THEN 1 ELSE 0 END AS isObese
FROM patients;

SELECT p.patient_id,
       p.first_name,
       p.last_name,
       d.specialty
FROM patients p
JOIN admissions a
ON p.patient_id = a.patient_id
JOIN doctors d
ON a.attending_doctor_id = d.doctor_id
WHERE a.diagnosis = 'Epilepsy'
AND d.first_name = 'Lisa';