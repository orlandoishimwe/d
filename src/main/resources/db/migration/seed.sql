DO $$
DECLARE
    d_math UUID := gen_random_uuid();  d_essay UUID := gen_random_uuid();
    d_prog UUID := gen_random_uuid();  d_sci   UUID := gen_random_uuid();
    c101 UUID := gen_random_uuid();    c102 UUID := gen_random_uuid();
    c103 UUID := gen_random_uuid();    c104 UUID := gen_random_uuid();
    s1 UUID := gen_random_uuid();      s2 UUID := gen_random_uuid();
    s3 UUID := gen_random_uuid();      s4 UUID := gen_random_uuid();
    s5 UUID := gen_random_uuid();
    e1 UUID := gen_random_uuid();      e2 UUID := gen_random_uuid();
    e3 UUID := gen_random_uuid();
BEGIN
    INSERT INTO discipline (id, name) VALUES
        (d_math, 'Mathematics'), (d_essay, 'Essay Writing'),
        (d_prog, 'Programming'), (d_sci, 'Science');
    INSERT INTO course (id, course_number, name) VALUES
        (c101, 101, 'Calculus I'), (c102, 102, 'Academic Writing'),
        (c103, 103, 'Java Programming'), (c104, 104, 'General Science');
    INSERT INTO student (id, first_name, last_name, student_number, email) VALUES
        (s1, 'Orlando', 'Havugintwari', '27281', 'orlando@example.com'),
        (s2, 'Grace',   'Havugintwari', '27282', 'grace@example.com'),
        (s3, 'Aline',   'Uwase',        '27283', 'aline@example.com'),
        (s4, 'Eric',    'Mugisha',      '27284', 'eric@example.com'),
        (s5, 'Divine',  'Ingabire',     '27285', 'divine@example.com');
    INSERT INTO examiner (id, first_name, last_name, email, course_id) VALUES
        (e1, 'Patrick', 'Dushimimana', 'patrick@example.com', c103),
        (e2, 'Claire',  'Mukamana',    'claire@example.com',  c102),
        (e3, 'Jean',    'Habimana',    'jean@example.com',    c101);
    INSERT INTO examiner_discipline (examiner_id, discipline_id) VALUES
        (e1, d_prog), (e1, d_math),
        (e2, d_essay),
        (e3, d_math), (e3, d_sci);
    INSERT INTO submission (id, submitted_date, status, title, file_name, student_id, examiner_id) VALUES
        (gen_random_uuid(), CURRENT_DATE + 1, 'UPLOADED',  'Java Loops Exercise',   'loops.pdf',     s1, e1),
        (gen_random_uuid(), CURRENT_DATE + 2, 'UPLOADED',  'Essay on Technology',   'essay1.docx',   s2, e2),
        (gen_random_uuid(), CURRENT_DATE + 3, 'AI_GRADED', 'Calculus Problem Set',  'calculus.pdf',  s3, e3),
        (gen_random_uuid(), CURRENT_DATE + 4, 'REVIEWED',  'Argument Structure',    'argument.docx', s1, e2),
        (gen_random_uuid(), CURRENT_DATE + 5, 'REVIEWED',  'Spring Boot Mini App',  'app.zip',       s4, e1),
        (gen_random_uuid(), CURRENT_DATE + 6, 'REJECTED',  'Science Lab Report',    'lab.pdf',       s5, e3);
END $$;
