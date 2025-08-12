-- 오라클에서 조건 처리

SELECT NAME, PAY, BONUS, PAY+BONUS
FROM PROFESSOR;

-- NVL
SELECT NAME, BONUS, NVL(BONUS, 0)
FROM PROFESSOR;

SELECT NAME, PAY, BONUS
FROM PROFESSOR
WHERE PAY+NVL(BONUS,0) >= 300;

-- NVL2
SELECT BONUS, NVL2(BONUS, 1000, 0)
FROM PROFESSOR;

--------------------------------
-- DECODE - 자바의 조건문(IF)
-- DECODE(컬럼명, '조건값', '조건값이 컬럼값이랑 동일할 때 출력할 값', '조건 만족 안했을떄 출력할 값')
SELECT 
    ENAME,
    JOB,
    DECODE(JOB, 'MANAGER', '매니저!', 'SALESMAN', '세일즈맨!', '그외') AS 직업 
FROM EMP;

-- 주민번호 7번째가 1,3 이면 '남자', 2,4면 '여자'
SELECT NAME, DECODE(SUBSTR(JUMIN,7,1), 1, '남자', 3, '남자', '여자') AS 성별
FROM STU;
    

SELECT * FROM STU;
SELECT NAME, DECODE(SUBSTR(JUMIN,7,1), 1, '남자', '여자') AS 성별
FROM STU;

-- CASE - WHEN (DECODE보다 좀더 복잡한 처리 가능한 IF문)

SELECT * FROM PROFESSOR;
SELECT
    PAY,
    CASE
        WHEN PAY >= 500 THEN '고소득'
        WHEN PAY BETWEEN 300 AND 500 THEN '적당히 받음'
        ELSE '화이팅'
    END 급여정보
FROM PROFESSOR;

SELECT *
FROM PROFESSOR
WHERE BONUS IS NOT NULL; 

SELECT *
FROM STUDENT;
-- 서브쿼리(쿼리 안에 또다른 쿼리)
SELECT *
FROM STUDENT
WHERE STU_HEIGHT = (
    SELECT MAX(STU_HEIGHT) 
    FROM STUDENT
);

SELECT MAX(STU_HEIGHT)
FROM STUDENT;

-- 학생들의 전체 평균 키보다 큰 키를 가진 학생 출력

SELECT *
FROM STUDENT
WHERE STU_HEIGHT > (
    SELECT AVG(STU_HEIGHT)
    FROM STUDENT
);

--1. 81년도에 입사한 교수들의 목록을 출력하시오. (PROFESSOR)
SELECT * 
FROM PROFESSOR
WHERE SUBSTR(HIREDATE, 1, 2) = 81;

SELECT *
FROM PROFESSOR
WHERE TO_CHAR(HIREDATE,'YY') = 81;

--2. 학번이 94, 95학번(STUNO의 첫 2글자)인 학생들의 평균 키를 구하시오. (STU)
SELECT * FROM STU;


SELECT AVG(HEIGHT)
FROM STU
WHERE SUBSTR(STUNO, 1, 2) IN (94, 95);

--3. EMAIL을 *****@abc.net형태로 출력하시오. (PROFESSOR)
SELECT * FROM PROFESSOR;



SELECT LPAD(
    SUBSTR
        (
        EMAIL, 
        INSTR(EMAIL, '@'),
        LENGTH(EMAIL)
        ), 
    LENGTH(EMAIL), 
    '*'
    ) 
FROM PROFESSOR;

     
--	 조건) *의 개수는 @앞의 글자 개수와 같아야 함.

--4. 학생들의 남,녀 학생수를 아래 이미지와 같이 구하시오. (STU)
--   조건) 성별은 JUMIN 컬럼의 7번째 숫자를 기준으로 1이면 '남자' 2면 '여자'
SELECT * FROM STU;

SELECT 
        COUNT(DECODE(SUBSTR(JUMIN, 7, 1), 1, '남자', NULL)) 남자, 
        COUNT(DECODE(SUBSTR(JUMIN, 7, 1), 2, '여자', NULL)) 여자
FROM STU;

-- 서브 쿼리 - 쿼리 안에 또다른 쿼리

SELECT MAX(PAY)
FROM PROFESSOR;
-- 급여 가장 많이 받는 사람 + 가장 적게 받는 사람
SELECT *
FROM PROFESSOR
WHERE PAY IN(
    SELECT MAX(PAY), MIN(PAY)
    FROM PROFESSOR
);

SELECT *
FROM PROFESSOR
WHERE DEPTNO IN (
    SELECT DEPTNO
    FROM DEPARTMENT
    WHERE DNAME IN ('컴퓨터공학과', '멀티미디어공학과')
);

SELECT DEPTNO
FROM DEPARTMENT
WHERE DNAME = '컴퓨터공학과';

SELECT
    STU_NAME,
    (SELECT COUNT(*) FROM STUDENT)
FROM STUDENT;



