-- Create the STUDENT table if it does not exist
-- NOT NULL is used for NAME to ensure that every student record has a name
CREATE TABLE IF NOT EXISTS STUDENT (
    ROLL_NO TEXT PRIMARY KEY,
    NAME TEXT NOT NULL,
    ADDRESS TEXT,
    PHONE TEXT,
    AGE INTEGER
);

-- Insert sample data into the STUDENT table
INSERT INTO STUDENT (ROLL_NO, NAME, ADDRESS, PHONE, AGE) VALUES
('1', 'HARRY POTTER', 'HOGWARTS', '******', 18),
('2', 'PERCY JACKSON', 'SEA OF MONSTERS', '******', 19),
('3', 'MAGNUS CHASE', 'VALHALLA', '******', 20),
('4', 'HERMIONE GRANGER', 'HOGWARTS', '******', 18),
('5', 'ANNABETH CHASE', 'SEA OF MONSTERS', '******', 19);

-- Select all records from the STUDENT table to verify insertion
SELECT * FROM STUDENT;


-- Query students who are 18 years old and live in HOGWARTS
SELECT * FROM STUDENT WHERE AGE = 18 AND ADDRESS = 'HOGWARTS';


-- Query students named Harry Potter or Magnus Chase
SELECT * FROM STUDENT WHERE NAME = 'HARRY POTTER' OR NAME = 'MAGNUS CHASE';


-- Query students named Harry Potter or aged 20
SELECT * FROM STUDENT WHERE NAME = 'HARRY POTTER' OR AGE = 20;


-- Query students aged 18 and named Harry Potter or Hermione Granger
SELECT * FROM STUDENT WHERE AGE = 18 AND (NAME = 'HARRY POTTER' OR NAME = 'HERMIONE GRANGER');