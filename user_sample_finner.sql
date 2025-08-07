-- ���[�U�[�̍쐬�E�����t�^
ALTER SESSION SET CONTAINER = XEPDB1;
CREATE USER console_crud_user IDENTIFIED BY systemsss;
GRANT ALL PRIVILEGES TO console_crud_user;


-- �����e�[�u���̍쐬
CREATE TABLE department  (
  dept_id NUMBER(1) PRIMARY KEY,
  dept_name VARCHAR2(30 CHAR) NOT NULL
);


-- �Ј��e�[�u���̍쐬
CREATE TABLE employee (
  emp_id NUMBER(4) PRIMARY KEY,
  emp_name VARCHAR2(30 CHAR) NOT NULL,
  gender NUMBER(1) NOT NULL,
  birthday DATE NOT NULL,
  dept_id NUMBER(1) NOT NULL REFERENCES department(dept_id)
);


-- �V�[�P���X�̍쐬
CREATE SEQUENCE seq_emp NOCACHE;


-- 1:営業部 
--2:経理部 
--3:総務部

INSERT INTO department (dept_id, dept_name) VALUES (1,'営業部');
INSERT INTO department (dept_id, dept_name)VALUES (2,'経理部');
INSERT INTO department (dept_id, dept_name)VALUES (3,'総務部');

ok
-- �Ј��e�[�u���ւ̃��R�[�h�o�^
INSERT INTO employee( emp_id,emp_name,gender,birthday,dept_id ) VALUES (seq_emp.NEXTVAL, '��ؑ��Y', 1, '1986/10/12', 1);
INSERT INTO employee ( emp_id,emp_name,gender,birthday,dept_id )VALUES (seq_emp.NEXTVAL, '�c����Y', 1, '1979/07/02', 2);
INSERT INTO employee (emp_id,emp_name,gender,birthday,dept_id )VALUES (seq_emp.NEXTVAL, '�n�ӉԎq', 2, '1988/04/23', 2);


COMMIT;
