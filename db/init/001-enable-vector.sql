-- 容器首次初始化数据卷（pgdata 为空）时自动执行；已有数据的卷不会重复执行
create extension if not exists vector;
