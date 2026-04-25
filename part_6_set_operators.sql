CREATE SCHEMA nairobi_academy;
set search_path to nairobi_academy;

CREATE TABLE students (
    student_id      INT          PRIMARY KEY,
    first_name      VARCHAR(50)  NOT NULL,
    last_name       VARCHAR(50)  NOT NULL,
    gender          VARCHAR(1),
    date_of_birth   DATE,
    class           VARCHAR(10),
    city            VARCHAR(50)
);

CREATE TABLE subjects (
    subject_id    INT           PRIMARY KEY,
    subject_name  VARCHAR(100) NOT NULL UNIQUE,
    department    VARCHAR(50),
    teacher_name  VARCHAR(100),
    credits       INT
);

CREATE TABLE exam_results (
    result_id   INT   PRIMARY KEY,
    student_id  INT   NOT NULL,
    subject_id  INT   NOT NULL,
    marks       INT   NOT NULL,
    exam_date   DATE,
    grade       VARCHAR(2)
);

ALTER TABLE students
ADD COLUMN phone_number VARCHAR(20);

ALTER TABLE subjects
RENAME COLUMN credits TO credit_hours;

ALTER TABLE students
DROP COLUMN phone_number;

INSERT INTO students (student_id, first_name, last_name, gender, date_of_birth, class, city)
VALUES
    (1, 'Amina',  'Wanjiku', 'F', '2008-03-12', 'Form 3', 'Nairobi'),
    (2, 'Brian',  'Ochieng', 'M', '2007-07-25', 'Form 4', 'Mombasa'),
    (3, 'Cynthia','Mutua',   'F', '2008-11-05', 'Form 3', 'Kisumu'),
    (4, 'David',  'Kamau',   'M', '2007-02-18', 'Form 4', 'Nairobi'),
    (5, 'Esther', 'Akinyi',  'F', '2009-06-30', 'Form 2', 'Nakuru'),
    (6, 'Felix',  'Otieno',  'M', '2009-09-14', 'Form 2', 'Eldoret'),
    (7, 'Grace',  'Mwangi',  'F', '2008-01-22', 'Form 3', 'Nairobi'),
    (8, 'Hassan', 'Abdi',    'M', '2007-04-09', 'Form 4', 'Mombasa'),
    (9, 'Ivy',    'Chebet',  'F', '2009-12-01', 'Form 2', 'Nakuru'),
    (10,'James',  'Kariuki', 'M', '2008-08-17', 'Form 3', 'Nairobi');


INSERT INTO subjects (subject_id, subject_name, department, teacher_name, credit_hours)
VALUES
    (1,  'Mathematics',     'Sciences',   'Mr. Njoroge',  4),
    (2,  'English',         'Languages',  'Ms. Adhiambo', 3),
    (3,  'Biology',         'Sciences',   'Ms. Otieno',   4),
    (4,  'History',         'Humanities', 'Mr. Waweru',   3),
    (5,  'Kiswahili',       'Languages',  'Ms. Nduta',    3),
    (6,  'Physics',         'Sciences',   'Mr. Kamande',  4),
    (7,  'Geography',       'Humanities', 'Ms. Chebet',   3),
    (8,  'Chemistry',       'Sciences',   'Ms. Muthoni',  4),
    (9,  'Computer Studies','Sciences',   'Mr. Oduya',    3),
    (10, 'Business Studies','Humanities', 'Ms. Wangari',  3);


INSERT INTO exam_results (result_id, student_id, subject_id, marks, exam_date, grade)
VALUES
    (1,  1, 1, 78, '2024-03-15', 'B'),
    (2,  1, 2, 85, '2024-03-16', 'A'),
    (3,  2, 1, 92, '2024-03-15', 'A'),
    (4,  2, 3, 55, '2024-03-17', 'C'),
    (5,  3, 2, 49, '2024-03-16', 'D'),
    (6,  3, 4, 71, '2024-03-18', 'B'),
    (7,  4, 1, 88, '2024-03-15', 'A'),
    (8,  4, 6, 63, '2024-03-19', 'C'),
    (9,  5, 5, 39, '2024-03-20', 'F'),
    (10, 6, 9, 95, '2024-03-21', 'A');


SELECT * FROM students;

SELECT * FROM subjects;

SELECT * FROM exam_results;


CREATE SCHEMA city_hospital;

Set search_path to  city_hospital;

CREATE TABLE departments (
    dept_id       INT          PRIMARY KEY,
    dept_name     VARCHAR(100) NOT NULL,
    location      VARCHAR(50),
    head_of_dept  VARCHAR(100)
);

CREATE TABLE doctors (
    doctor_id     INT          PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    specialisation VARCHAR(100),
    dept_id       INT,
    years_exp     INT,
    supervisor_id INT
);


CREATE TABLE patients (
    patient_id    INT          PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    age           INT,
    gender        VARCHAR(1),
    city          VARCHAR(50),
    blood_type    VARCHAR(5)
);

CREATE TABLE appointments (
    appointment_id  INT  PRIMARY KEY,
    patient_id      INT  NOT NULL,
    doctor_id       INT  NOT NULL,
    appt_date       DATE,
    diagnosis       VARCHAR(200),
    fee             DECIMAL(8,2)
);

CREATE TABLE prescriptions (
    prescription_id  INT          PRIMARY KEY,
    appointment_id   INT          NOT NULL,
    medicine_name    VARCHAR(100),
    dosage           VARCHAR(50),
    days             INT
);

INSERT INTO departments (dept_id, dept_name, location, head_of_dept) VALUES
    (1,  'Cardiology',        'Block A', 'Dr. Omondi'),
    (2,  'Paediatrics',       'Block B', 'Dr. Wambua'),
    (3,  'Orthopaedics',      'Block C', 'Dr. Mutua'),
    (4,  'Neurology',         'Block A', 'Dr. Achieng'),
    (5,  'General Surgery',   'Block D', 'Dr. Kamau'),
    (6,  'Dermatology',       'Block E', 'Dr. Njoroge'),
    (7,  'Oncology',          'Block F', 'Dr. Chebet'),
    (8,  'Ophthalmology',     'Block B', 'Dr. Otieno'),
    (9,  'Psychiatry',        'Block G', 'Dr. Kariuki'),
    (10, 'Emergency Medicine','Block H', 'Dr. Abdi');

INSERT INTO doctors (doctor_id, full_name, specialisation, dept_id, years_exp, supervisor_id) VALUES
    (1,  'Dr. Amina Omondi',  'Cardiologist',      1, 12, NULL),
    (2,  'Dr. Brian Wambua',  'Paediatrician',     2,  8, 1),
    (3,  'Dr. Clara Mutua',   'Orthopaedic Surg.', 3, 15, 1),
    (4,  'Dr. David Achieng', 'Neurologist',       4,  6, 1),
    (5,  'Dr. Esther Kamau',  'General Surgeon',   5, 10, 3),
    (6,  'Dr. Felix Njoroge', 'Dermatologist',     6,  4, 3),
    (7,  'Dr. Grace Chebet',  'Oncologist',        7,  9, 1),
    (8,  'Dr. Hassan Otieno', 'Ophthalmologist',   8,  7, 2),
    (9,  'Dr. Ivy Kariuki',   'Psychiatrist',      9,  5, 2),
    (10, 'Dr. James Abdi',    'Emergency Med.',    10, 11, NULL);


INSERT INTO patients (patient_id, full_name, age, gender, city, blood_type) VALUES
    (1,  'Mwangi Njoroge',   45, 'M', 'Nairobi',  'A+'),
    (2,  'Fatuma Said',       32, 'F', 'Mombasa',  'B+'),
    (3,  'Peter Kimani',      58, 'M', 'Kisumu',   'O+'),
    (4,  'Aisha Waweru',      27, 'F', 'Nairobi',  'AB+'),
    (5,  'John Odhiambo',     63, 'M', 'Eldoret',  'A-'),
    (6,  'Mary Chebet',       41, 'F', 'Nakuru',   'O-'),
    (7,  'Ali Hassan',        35, 'M', 'Mombasa',  'B-'),
    (8,  'Grace Muthoni',     29, 'F', 'Nairobi',  'A+'),
    (9,  'Samuel Otieno',     52, 'M', 'Kisumu',   'AB-'),
    (10, 'Winnie Adhiambo',   38, 'F', 'Nairobi',  'O+');


INSERT INTO appointments (appointment_id, patient_id, doctor_id, appt_date, diagnosis, fee) VALUES
    (1,  1,  1, '2024-04-01', 'Hypertension',       2500.00),
    (2,  2,  2, '2024-04-02', 'Child Fever',        1500.00),
    (3,  3,  3, '2024-04-03', 'Knee Fracture',      5000.00),
    (4,  4,  4, '2024-04-04', 'Migraine',           3000.00),
    (5,  5,  5, '2024-04-05', 'Appendicitis',       8000.00),
    (6,  6,  1, '2024-04-06', 'Arrhythmia',         2500.00),
    (7,  7,  7, '2024-04-07', 'Lung Cancer Screen', 6000.00),
    (8,  8,  6, '2024-04-08', 'Eczema',             1800.00),
    (9,  1,  4, '2024-04-09', 'Headache Follow-up', 1500.00),
    (10, 3,  5, '2024-04-10', 'Post-op Review',     2000.00);


INSERT INTO prescriptions (prescription_id, appointment_id, medicine_name, dosage, days) VALUES
    (1,  1,  'Amlodipine',      '5mg once daily',    30),
    (2,  2,  'Paracetamol',     '250mg three daily',  5),
    (3,  3,  'Ibuprofen',       '400mg twice daily', 14),
    (4,  4,  'Sumatriptan',     '50mg when needed',   7),
    (5,  5,  'Metronidazole',   '500mg three daily',  7),
    (6,  6,  'Bisoprolol',      '2.5mg once daily',  30),
    (7,  7,  'Carboplatin',     '300mg IV weekly',   12),
    (8,  8,  'Hydrocortisone',  '1% cream twice',    14),
    (9,  9,  'Ibuprofen',       '400mg three daily',  5),
    (10, 10, 'Amoxicillin',     '500mg three daily',  7);

select*from departments;
select*from doctors;
select*from patients;
select*from appointments;
select*from prescriptions;


select city from nairobi_academy.students
union
select city from city_hospital.patients
order by city;


select first_name as name, 'Student' as source 
from nairobi_academy.students
union all
select full_name as name, 'Patient' as source 
from city_hospital.patients
order by name;

select city from nairobi_academy.students
intersect
select city from city_hospital.patients
order by city;


select first_name as person_name, 'Student' as source 
from nairobi_academy.students
union all
select full_name as person_name, 'Patient' as source 
from city_hospital.patients
order by person_name;