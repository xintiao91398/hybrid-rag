# hybrid-rag

混合检索（BM25 + 向量 + RRF 融合 + 重排）的知识库问答引擎，附带一套可量化的离线评测。

> 开发中。当前进度：第 0 期（环境与骨架）。

## 目录结构

- `retrieval/`：Python 检索服务（FastAPI）
- `rag-server/`：Spring Boot 后端服务
- `db/init/`：数据库首次初始化时自动执行的脚本
- `compose.yaml`：本地依赖服务（PostgreSQL 17 + pgvector）

## 环境要求

- JDK 25
- Python 3.14
- Docker Desktop（国内网络需在 Settings → Docker Engine 中配置 `registry-mirrors`，否则拉不到镜像）

## 本地运行

### 1. 数据库

在仓库根目录执行：

```bat
copy .env.example .env
```

编辑 `.env` 填入数据库密码（`.env` 已被 git 忽略，不会被提交），然后启动：

```bat
docker compose up -d
```

- 地址：`127.0.0.1:5432`，端口只对本机开放
- 库名、用户名：均为 `rag`
- `vector` 扩展由 `db/init/001-enable-vector.sql` 在数据卷首次初始化时自动启用

停止并清空数据：`docker compose down -v`。

### 2. Python 检索服务

在仓库根目录执行：

```bat
python -m venv .venv
.venv\Scripts\pip install -r retrieval\requirements.txt
cd retrieval
..\.venv\Scripts\python -m uvicorn app.main:app --port 8000
```

访问 <http://127.0.0.1:8000/ping>，返回 `{"pong":true}`。

### 3. Spring Boot 服务

```bat
cd rag-server
mvnw.cmd spring-boot:run
```

访问 <http://127.0.0.1:8080/ping>，返回 `{"pong":true}`。
