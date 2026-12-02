오라클 관련 내용 정리


오라클 프로시저 테이블 전체타입 및 Row 단위 컬럼값을 변수로 지정가능
- V_TABLE_NAME table_name % ROWTYPE  -> 테이블 전체 컬럼 타입 및 컬럼을 참조가능
- V_COL_NAME  table_name.col_name  % TYPE  -> 하나의 컬럼값 타입만 참조