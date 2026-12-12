-- DDL(데이터 정의어)
-- 테이블 변경

-- 컬럼 (속성) 추가
ALTER TABLE 고객
        ADD 가입날짜 DATE;

-- 컬럼 (속성) 추가
ALTER TABLE 고객
        DROP COLUMN 가입날짜;

-- 제약조건 추가
ALTER TABLE 고객
        ADD CONSTRAINT check_age CHECK(나이>=20);

-- 제약조건 삭제
ALTER TABLE 고객
        DROP CONSTRAINT check_age;

-- 테이블 삭제
DROP TABLE 배송업체;

-- DML(데이터 조작어)
-- insert(테이블에 데이터를 삽입)

-- 고객 테이블에 행 삽입
-- 모든 컬럼에 값 삽입

-- 1번 방식: 테이블명()안에 모든 컬럼리스트를 나열
INSERT INTO 고객(고객아이디, 고객이름, 나이, 등급, 직업, 적립금)
        VALUES('banana', '김태경', 25, 'VIP', '간호사', 2500);

-- 2번 방식: 테이블명()안에 모든 컬럼리스트 생략
INSERT INTO 고객
        VALUES('carrot', '이수안', 28, 'gold', '교사', 4500);

-- 3번 방식: 컬럼의 순서를 변경
INSERT INTO 고객 (고객아이디, 고객이름, 직업, 등급, 적립금, 나이)
        VALUES('orange', '김단우', '학생', 'silver', 0, 22);

-- 4번 방식: 컬럼 일부를 리스트에서 생략
INSERT INTO 고객(고객아이디, 고객이름, 등급, 직업)
        VALUES('melon', '윤예서', 'gold', '회사원');

INSERT INTO 고객 (고객아이디, 고객이름, 등급, 직업, 적립금)
        VALUES('peach', '김대환', 'silver', '의사', 300);

INSERT INTO 고객(고객아이디, 고객이름, 나이, 등급, 직업, 적립금)
        VALUES('pear', '이시후', 31, 'silver', '회사원', 500);

SELECT * FROM 고객;

-- 제품 테이블에 데이터 삽입

INSERT INTO 제품 VALUES ('p02', '매운쫄면', 2500, 5500, '민국푸드');
INSERT INTO 제품 VALUES ('p03', '쿵떡파이', 3600, 2600, '한빛제과');
INSERT INTO 제품 VALUES ('p04', '맛난초콜릿', 1250, 2500, '한빛제과');
INSERT INTO 제품 VALUES ('p05', '얼큰라면', 2200, 1200, '대한식품');
INSERT INTO 제품 VALUES ('p06', '통통우동', 1000, 1550, '민국푸드');
INSERT INTO 제품 VALUES ('p07', '달콤비스킷', 1650, 1500, '한빛제과');

SELECT * FROM 제품;

-- 주문 테이블에 데이터 삽입

INSERT INTO 주문 VALUES ('o02', 'melon', 'p01', 5, '인천시 계양구', '22/01/10');
INSERT INTO 주문 VALUES ('o03', 'banana', 'p06', 45, '경기도 부천시', '22/01/11');
INSERT INTO 주문 VALUES ('o04', 'carrot', 'p02', 8, '부산시 금정구', '22/02/01');
INSERT INTO 주문 VALUES ('o05', 'melon', 'p06', 36, '경기도 용인시', '22/02/20');
INSERT INTO 주문 VALUES ('o06', 'banana', 'p01', 19, '충청북도 보은군', '22/03/02');
INSERT INTO 주문 VALUES ('o07', 'apple', 'p03', 22, '서울시 영등포구', '22/03/15');
INSERT INTO 주문 VALUES ('o08', 'pear', 'p02', 50, '강원도 춘천시', '22/04/10');
INSERT INTO 주문 VALUES ('o09', 'banana', 'p04', 15, '전라남도 목포시', '22/04/11');
INSERT INTO 주문 VALUES ('o010', 'carrot', 'p03', 20, '경기도 안양시', '22/05/22');

SELECT * FROM 주문;
