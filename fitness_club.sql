-- ============================================
-- Fitness club database
-- ============================================

CREATE DATABASE fitness_club;

CREATE SCHEMA gym;

-- ============================================
-- table: members
-- ============================================

CREATE TABLE gym.members (
    member_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10) NOT NULL CHECK (gender IN ('Male','Female')),
    birth_date DATE CHECK (birth_date > '2000-01-01'),
    email VARCHAR(120) UNIQUE
);

-- ============================================
-- table: trainers
-- ============================================

CREATE TABLE gym.trainers (
    trainer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL CHECK (hire_date > '2000-01-01')
);

-- ============================================
-- table: memberships
-- ============================================

CREATE TABLE gym.memberships (
    membership_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    membership_type VARCHAR(50) NOT NULL UNIQUE,
    price DECIMAL(8,2) CHECK (price >= 0)
);

-- ============================================
-- table: member_membership
-- ============================================

CREATE TABLE gym.member_membership (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    member_id INT NOT NULL,
    membership_id INT NOT NULL,
    start_date DATE NOT NULL CHECK (start_date > '2000-01-01'),

    CONSTRAINT fk_member
    FOREIGN KEY(member_id)
    REFERENCES gym.members(member_id),

    CONSTRAINT fk_membership
    FOREIGN KEY(membership_id)
    REFERENCES gym.memberships(membership_id)
);

-- ============================================
-- table: workout_types
-- ============================================

CREATE TABLE gym.workout_types (
    workout_type_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    workout_name VARCHAR(100) NOT NULL UNIQUE
);

-- ============================================
-- table: workout_sessions
-- ============================================

CREATE TABLE gym.workout_sessions (
    session_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    workout_type_id INT NOT NULL,
    trainer_id INT NOT NULL,
    session_date DATE CHECK (session_date > '2000-01-01'),

    FOREIGN KEY(workout_type_id)
    REFERENCES gym.workout_types(workout_type_id),

    FOREIGN KEY(trainer_id)
    REFERENCES gym.trainers(trainer_id)
);

-- ============================================
-- table: attendance
-- ============================================

CREATE TABLE gym.attendance (
    attendance_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    member_id INT NOT NULL,
    session_id INT NOT NULL,

    FOREIGN KEY(member_id)
    REFERENCES gym.members(member_id),

    FOREIGN KEY(session_id)
    REFERENCES gym.workout_sessions(session_id)
);

-- ============================================
-- table: equipment
-- ============================================

CREATE TABLE gym.equipment (
    equipment_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    equipment_name VARCHAR(100) NOT NULL UNIQUE,
    purchase_date DATE CHECK (purchase_date > '2000-01-01')
);

-- ============================================
-- table: trainer_equipment
-- many-to-many relation
-- ============================================

CREATE TABLE gym.trainer_equipment (
    trainer_id INT,
    equipment_id INT,

    PRIMARY KEY (trainer_id, equipment_id),

    FOREIGN KEY(trainer_id)
    REFERENCES gym.trainers(trainer_id),

    FOREIGN KEY(equipment_id)
    REFERENCES gym.equipment(equipment_id)
);

-- ============================================
-- table: payments
-- ============================================

CREATE TABLE gym.payments (
    payment_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    member_id INT NOT NULL,
    payment_amount DECIMAL(8,2) NOT NULL CHECK (payment_amount >= 0),
    payment_date DATE CHECK (payment_date > '2000-01-01'),

    FOREIGN KEY(member_id)
    REFERENCES gym.members(member_id)
);

-- ============================================
-- inserting data
-- ============================================

INSERT INTO gym.members (full_name, gender, birth_date, email) VALUES
('John Smith','Male','2001-05-10','john.smith@email.com'),
('Anna Petrova','Female','2002-07-15','anna.petrova@email.com'),
('Michael Brown','Male','2003-09-11','michael.b@email.com');

INSERT INTO gym.trainers (full_name, specialization, hire_date) VALUES
('David Miller','Strength training','2018-03-01'),
('Olga Ivanova','Yoga instructor','2019-06-15');

INSERT INTO gym.memberships (membership_type, price) VALUES
('Basic',40),
('Premium',70);

INSERT INTO gym.member_membership (member_id, membership_id, start_date) VALUES
(1,1,'2023-01-01'),
(2,2,'2023-02-01'),
(3,1,'2023-03-01');

INSERT INTO gym.workout_types (workout_name) VALUES
('Yoga'),
('Crossfit'),
('Cardio');

INSERT INTO gym.workout_sessions (workout_type_id, trainer_id, session_date) VALUES
(1,2,'2024-02-01'),
(2,1,'2024-02-02');

INSERT INTO gym.attendance (member_id, session_id) VALUES
(1,1),
(2,1),
(3,2);

INSERT INTO gym.equipment (equipment_name, purchase_date) VALUES
('Treadmill','2018-05-01'),
('Bench Press','2019-04-01');

INSERT INTO gym.trainer_equipment (trainer_id, equipment_id) VALUES
(1,2),
(2,1);

INSERT INTO gym.payments (member_id, payment_amount, payment_date) VALUES
(1,40,'2024-01-05'),
(2,70,'2024-01-10'),
(3,40,'2024-01-15');

-- ============================================
-- add record_ts column to all tables
-- ============================================

ALTER TABLE gym.members ADD COLUMN record_ts DATE DEFAULT CURRENT_DATE;
ALTER TABLE gym.trainers ADD COLUMN record_ts DATE DEFAULT CURRENT_DATE;
ALTER TABLE gym.memberships ADD COLUMN record_ts DATE DEFAULT CURRENT_DATE;
ALTER TABLE gym.member_membership ADD COLUMN record_ts DATE DEFAULT CURRENT_DATE;
ALTER TABLE gym.workout_types ADD COLUMN record_ts DATE DEFAULT CURRENT_DATE;
ALTER TABLE gym.workout_sessions ADD COLUMN record_ts DATE DEFAULT CURRENT_DATE;
ALTER TABLE gym.attendance ADD COLUMN record_ts DATE DEFAULT CURRENT_DATE;
ALTER TABLE gym.equipment ADD COLUMN record_ts DATE DEFAULT CURRENT_DATE;
ALTER TABLE gym.trainer_equipment ADD COLUMN record_ts DATE DEFAULT CURRENT_DATE;

ALTER TABLE gym.payments ADD COLUMN record_ts DATE DEFAULT CURRENT_DATE;
