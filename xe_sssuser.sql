SELECT el.EMP_ID, el.EMP_NAME, si.dep_name
FROM employee el
LEFT OUTER JOIN DEPT si
ON el.EMP_ID = si.DEPT_ID
GROUP BY el.EMP_ID, el.EMP_NAME, si.dep_name
HAVING el.EMP_ID = 1;
SELECT * FROM emp;
CREATE TABLE employee ( 
  emp_id NUMBER(4) PRIMARY KEY, 
  emp_name VARCHAR2(30 CHAR) NOT NULL, 
  gender NUMBER(1) NOT NULL, 
  birthday DATE 
); 
CREATE TABLE plan (
    planno VARCHAR2(4) PRIMARY KEY, -- 予定 NO
    empno VARCHAR2(3), -- 社員 NO（外部キー）
    scheduled_date DATE NOT NULL, -- 予定日
    plan VARCHAR2(200) NOT NULL -- 予定

);

INSERT INTO plan (planno, empno, scheduled_date, plan) VALUES ('0001', '001', TO_DATE('2007-02-03', 'YYYY-MM-DD'), '14時からA社様との面談');
INSERT INTO plan (planno, empno, scheduled_date, plan) VALUES ('0002', '003', TO_DATE('2007-02-03', 'YYYY-MM-DD'), '大阪出張');
INSERT INTO plan (planno, empno, scheduled_date, plan) VALUES ('0003', '003', TO_DATE('2007-02-05', 'YYYY-MM-DD'), '大阪出張');
INSERT INTO plan (planno, empno, scheduled_date, plan) VALUES ('0004', '001', TO_DATE('2007-02-04', 'YYYY-MM-DD'), '9時30分から進捗報告会');
INSERT INTO plan (planno, empno, scheduled_date, plan) VALUES ('0005', '001', TO_DATE('2007-02-06', 'YYYY-MM-DD'), '18時から経営会議');

SELECT Job FROM emp;
SELECT *FROM dept;
ALTER TABLE EMP
ADD LOC VARCHAR2(255 BYTE) ;
DELETE FROM dept where dept_id ='20';

SELECT MAX(hiredate) AS latest_hire_date
FROM EMP;
SELECT superior ,count(*) AS  行数
FROM EMP
GROUP BY 
    superior;

SELECT 
    job, AVG(sal) AS 平均給与
FROM 
    EMP
GROUP BY 
    job;
SELECT 
    plan.plan_no AS PLANNO, 
    plan.scheduled_date AS SCHEDULED_DATE, 
    plan.plan AS PLAN, 
    emp.emp_id AS EMPNO, 
    emp.ename AS ENAME, 
    dept.dname AS DNAME
FROM 
    plan
JOIN 
    emp ON plan.emp_no = emp.emp_no
JOIN 
    dept ON emp.dept_id = dept.dept_id
ORDER BY 
    plan.scheduled_date;


SELECT EMP_ID, EMP_NAME 
FROM employee
UNION
SELECT DEPT_ID,DEP_NAME
FROM DEPT;
SELECT *from plan;

SELECT 
    p.planno,
    TO_CHAR(p.scheduled_date, 'YY-MM-DD') AS scheduled_date,
    p.plan,
    e.empno,
    e.ename,
    d.dep_name
FROM 
    plan p
JOIN 
    emp e ON p.empno = e.empno
JOIN 
    dept d ON e.dept_id = d.dept_id
ORDER BY 
    p.planno;
 
 CREATE USER OraclePracticeUser IDENTIFIED BY systemsss;


--(4) dept テーブル、emp テーブル、plan テーブルからデータを検索しなさい。plan テーブル 
--もレコード件数を検索するものとし、下記の実行結果を参考にすること
SELECT 
    e.empno,
    e.ename,
    d.dep_name,
    COUNT(p.planno) AS 件数
FROM 
    plan p
JOIN 
    emp e ON p.empno = e.empno
JOIN 
    dept d ON e.dept_id = d.dept_id
GROUP BY 
    e.empno, e.ename, d.dep_name
ORDER BY 
    e.empno;
    COMMIT;
--   1) emp テーブルからデータを検索しなさい。給与が平均以上のデータを検索するものとし、 
--下記の実行結果を参考にすること。
SELECT empno, ename, sal
FROM emp
WHERE sal > (SELECT AVG(sal) FROM emp);

 

--(2) emp テーブルからデータを検索しなさい。同じ職種が 2 人以上存在するデータを検索する 
--ものとし、下記の実行結果を参考にすること。

--下記の実行結果を参考にすること。
SELECT empno, ename, job
FROM emp
WHERE job IN (
    SELECT job
    FROM emp
    GROUP BY job
    HAVING COUNT(*) >= 2
);