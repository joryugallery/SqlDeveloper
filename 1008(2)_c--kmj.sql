-- 그룹별 검색
-- 주문 테이블에서 주문고객별 주문한 제품의 총주문수량을 조회하시오.

SELECT 주문고객, SUM(수량) AS 총주문수량
    FROM 주문
    GROUP BY 주문고객;

-- 주문 테이블에서 각 주문고객이 주문한 제품의 총 주문수량을 주문제품별로 조회하시오.
SELECT 주문고객, SUM(수량) AS 총주문수량
    FROM 주문
    GROUP BY 주문제품, 주문고객
    ORDER BY 주문제품;

-- 조인(join) 검색
-- 주문, 제품테이블 조인(부모테이블의 외래키 (FK)와 자식테이블의 기본키 (PK) 속성)
-- 주문 테이블과 제품테이블을 조인하여 조회하시오.
SELECT *
    FROM 주문, 제품
    WHERE 주문제품 = 제품번호;

-- 주문 테이블과 제품테이블을 조인하여 조회하시오.(주문번호, 주문고객, 제품명, 단가, 제조업체 만 출력)
SELECT 주문번호, 주문고객, 제품명, 단가, 제조업체
    FROM 주문, 제품
    WHERE 주문제품 = 제품번호;

-- 주문 테이블과 제품, 고객 테이블을 조인하여 조회하시오.(주문번호, 주문고객, 고객이름, 제품명, 단가, 수량, 제조업체 만 출력)
SELECT 주문번호, 주문고객, 고객이름, 제품명, 단가, 수량, 제조업체
    FROM 주문, 제품, 고객
    WHERE 주문제품 = 제품번호 AND 주문고객 = 고객아이디;

-- apple 고객이 주문한 제품의 이름을 조회하시오.
SELECT DISTINCT 제품명
    FROM 제품, 주문
    WHERE 주문제품 = 제품번호 AND 주문고객 = 'apple';

-- 감자만두를 주문한 고객의 이름을 조회하시오.
SELECT DISTINCT 고객이름
    FROM 고객, 제품, 주문
    WHERE 주문제품 = 제품번호 AND 주문고객 = 고객아이디 AND 제품명 = '감자만두';

SELECT 고객아이디, 고객이름, 나이, 등급, 직업, 적립금, 제품번호, 제품명, 단가, 수량, 배송지, 주문일자
    FROM 고객, 제품, 주문
    WHERE 주문제품 = 제품번호 AND 주문고객 = 고객아이디 AND 제품명 = '감자만두';

-- 나이가 25세이상인 고객이 주문한 제품의 번호, 주문일자, 고객이름을 조회하시오.
SELECT 주문제품, 주문일자, 고객이름
    FROM 주문, 고객
    WHERE 고객아이디 = 주문고객 AND 나이 >= 25
    ORDER BY 주문제품;

-- 이수안 고객이 주문한 제품의 제품명을 조회하시오.
SELECT DISTINCT 제품명
    FROM 고객, 제품, 주문
    WHERE 주문제품 = 제품번호 AND 주문고객 = 고객아이디 AND 고객이름 = '이수안';

-- 이성윤 고객이 주문한 제품의 제품명을 조회하시오.
SELECT DISTINCT 제품명
    FROM 고객, 제품, 주문
    WHERE 주문제품 = 제품번호 AND 주문고객 = 고객아이디 AND 고객이름 = '이성윤';

-- 내부조인(Inner Join)
SELECT 고객이름, 주문제품, 주문일자
    FROM 고객 INNER JOIN 주문
    ON 고객아이디 = 주문고객;

-- 고객의 성이 정 또는 김 또는 고인 고객이 주문한 제품의 번호와 주문일자를 조회하시오.(단, 내부조인으로 작성하시오.)
SELECT 고객이름, 주문제품, 주문일자
    FROM 고객 INNER JOIN 주문
    ON 고객아이디 = 주문고객
    WHERE 고객이름 LIKE '정%' OR 고객이름 LIKE '김%' OR 고객이름 LIKE '고%';

-- 외부조인(Outer Join)
-- 주문하지 않은 고객도 포함해서 고객이름, 주문제품, 주문일자를 조회하시오.
SELECT 고객이름, 주문제품, 주문일자
    FROM 고객 LEFT OUTER JOIN 주문
    ON 고객아이디 = 주문고객;

SELECT 고객이름, 주문제품, 주문일자
    FROM 고객 RIGHT OUTER JOIN 주문
    ON 고객아이디 = 주문고객;

-- Sub Query(서브쿼리)
-- 달콤비스킷을 생산한 제조업체가 만든 제품들의 제품명과 단가를 조회하시오.
SELECT 제품명, 단가
    FROM 제품
    WHERE 제조업체 = (SELECT 제조업체 FROM 제품 WHERE 제품명 = '달콤비스킷');

-- 집계함수를 이용한 Sub Query
-- 적립금이 가장 적은 고객의 고객이름과 적립금을 조회하시오.
SELECT MIN(적립금)
    FROM 고객;

SELECT 고객이름, 적립금
    FROM 고객
    WHERE 적립금 = (SELECT MIN(적립금) FROM 고객);

-- 다중행 서브쿼리
-- banana 고객이 주문한 제품의 제품명, 제조업체를 조회하시오.
SELECT 주문제품
    FROM 주문
    WHERE 주문고객='banana';

SELECT 제품명, 제조업체
    FROM 제품
    WHERE 제품번호 IN(SELECT 주문제품 FROM 주문 WHERE 주문고객='banana');

-- banana 고객이 주문하지 않은 제품의 제품명, 제조업체를 조회하시오.
SELECT 제품명, 제조업체
    FROM 제품
    WHERE 제품번호 NOT IN(SELECT 주문제품 FROM 주문 WHERE 주문고객='banana');

-- 대한식품이 제조한 모든 제품의 단가보다 비싼 제품의 제품명, 단가, 제조업체를 조회하시오.
SELECT 단가
    FROM 제품
    WHERE 제조업체 = '대한식품';

SELECT 제품명, 단가, 제조업체
    FROM 제품
    WHERE 단가 > ALL(SELECT 단가 FROM 제품 WHERE 제조업체 = '대한식품');
