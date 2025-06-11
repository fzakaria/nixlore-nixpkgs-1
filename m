From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Wed, 11 Jun 2025 17:01:25 +0000
Message-ID: <407920.c2963557190@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2963557190
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407920`
Commit: `4aa8b35fdc04513021245eeab968662a7c490576`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- froide
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :x: 20 packages failed to build:

- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 19 packages built:

- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql_13_jit
- postgresql_14_jit
- postgresql_15_jit
- postgresql_16_jit
- postgresql_jit (postgresql_17_jit)
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- froide
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :x: 18 packages failed to build:

- private-gpt
- private-gpt.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 19 packages built:

- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql_13_jit
- postgresql_14_jit
- postgresql_15_jit
- postgresql_16_jit
- postgresql_jit (postgresql_17_jit)
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist

---
### `x86_64-darwin`

  :white_check_mark: 9 packages built:

- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql_13_jit
- postgresql_14_jit
- postgresql_15_jit
- postgresql_16_jit
- postgresql_jit (postgresql_17_jit)

---
### `aarch64-darwin`

  :white_check_mark: 9 packages built:

- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql_13_jit
- postgresql_14_jit
- postgresql_15_jit
- postgresql_16_jit
- postgresql_jit (postgresql_17_jit)

---

Error logs: `x86_64-linux`

python312Packages.pgvector
<pre>E   [SQL: CREATE EXTENSION IF NOT EXISTS vector]
E   (Background on this error at: https://sqlalche.me/e/20/tw8g)
=========================== short test summary info ============================
ERROR tests/test_django.py - django.db.utils.NotSupportedError: extension "vector" is not available
ERROR tests/test_peewee.py - peewee.NotSupportedError: extension "vector" is not available
ERROR tests/test_psycopg.py - psycopg.errors.FeatureNotSupported: extension "vector" is not available
ERROR tests/test_psycopg2.py - psycopg2.errors.FeatureNotSupported: extension "vector" is not available
ERROR tests/test_sqlmodel.py - sqlalchemy.exc.NotSupportedError: (psycopg2.errors.FeatureNotSupported) ext...
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 5 errors in 2.75s ===============================
stopping postgresql
waiting for server to shut down...2025-06-11 14:33:35.043 UTC [284] LOG:  received fast shutdown request
.2025-06-11 14:33:35.045 UTC [284] LOG:  aborting any active transactions
2025-06-11 14:33:35.047 UTC [284] LOG:  background worker "logical replication launcher" (PID 290) exited with exit code 1
2025-06-11 14:33:35.047 UTC [285] LOG:  shutting down
2025-06-11 14:33:35.049 UTC [285] LOG:  checkpoint starting: shutdown immediate
2025-06-11 14:33:35.730 UTC [285] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.104 s, sync=0.568 s, total=0.683 s; sync files=308, longest=0.018 s, average=0.002 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915758, redo lsn=0/1915758
2025-06-11 14:33:35.739 UTC [284] LOG:  database system is shut down
 done
server stopped</pre>

python313Packages.pgvector
<pre>E   [SQL: CREATE EXTENSION IF NOT EXISTS vector]
E   (Background on this error at: https://sqlalche.me/e/20/tw8g)
=========================== short test summary info ============================
ERROR tests/test_django.py - django.db.utils.NotSupportedError: extension "vector" is not available
ERROR tests/test_peewee.py - peewee.NotSupportedError: extension "vector" is not available
ERROR tests/test_psycopg.py - psycopg.errors.FeatureNotSupported: extension "vector" is not available
ERROR tests/test_psycopg2.py - psycopg2.errors.FeatureNotSupported: extension "vector" is not available
ERROR tests/test_sqlmodel.py - sqlalchemy.exc.NotSupportedError: (psycopg2.errors.FeatureNotSupported) ext...
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 5 errors in 2.67s ===============================
stopping postgresql
waiting for server to shut down....2025-06-11 14:33:35.097 UTC [284] LOG:  received fast shutdown request
2025-06-11 14:33:35.098 UTC [284] LOG:  aborting any active transactions
2025-06-11 14:33:35.100 UTC [284] LOG:  background worker "logical replication launcher" (PID 290) exited with exit code 1
2025-06-11 14:33:35.100 UTC [285] LOG:  shutting down
2025-06-11 14:33:35.102 UTC [285] LOG:  checkpoint starting: shutdown immediate
2025-06-11 14:33:35.795 UTC [285] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.100 s, sync=0.585 s, total=0.695 s; sync files=308, longest=0.018 s, average=0.002 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915758, redo lsn=0/1915758
2025-06-11 14:33:35.803 UTC [284] LOG:  database system is shut down
 done
server stopped</pre>

---

Error logs: `aarch64-linux`

python312Packages.pgvector
<pre>E   [SQL: CREATE EXTENSION IF NOT EXISTS vector]
E   (Background on this error at: https://sqlalche.me/e/20/tw8g)
=========================== short test summary info ============================
ERROR tests/test_django.py - django.db.utils.NotSupportedError: extension "vector" is not available
ERROR tests/test_peewee.py - peewee.NotSupportedError: extension "vector" is not available
ERROR tests/test_psycopg.py - psycopg.errors.FeatureNotSupported: extension "vector" is not available
ERROR tests/test_psycopg2.py - psycopg2.errors.FeatureNotSupported: extension "vector" is not available
ERROR tests/test_sqlmodel.py - sqlalchemy.exc.NotSupportedError: (psycopg2.errors.FeatureNotSupported) ext...
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 5 errors in 2.73s ===============================
stopping postgresql
waiting for server to shut down....2025-06-11 14:33:33.351 UTC [282] LOG:  received fast shutdown request
2025-06-11 14:33:33.354 UTC [282] LOG:  aborting any active transactions
2025-06-11 14:33:33.356 UTC [282] LOG:  background worker "logical replication launcher" (PID 288) exited with exit code 1
2025-06-11 14:33:33.357 UTC [283] LOG:  shutting down
2025-06-11 14:33:33.357 UTC [283] LOG:  checkpoint starting: shutdown immediate
2025-06-11 14:33:33.425 UTC [283] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.019 s, sync=0.048 s, total=0.068 s; sync files=308, longest=0.003 s, average=0.001 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915748, redo lsn=0/1915748
2025-06-11 14:33:33.439 UTC [282] LOG:  database system is shut down
 done
server stopped</pre>

python313Packages.pgvector
<pre>E   [SQL: CREATE EXTENSION IF NOT EXISTS vector]
E   (Background on this error at: https://sqlalche.me/e/20/tw8g)
=========================== short test summary info ============================
ERROR tests/test_django.py - django.db.utils.NotSupportedError: extension "vector" is not available
ERROR tests/test_peewee.py - peewee.NotSupportedError: extension "vector" is not available
ERROR tests/test_psycopg.py - psycopg.errors.FeatureNotSupported: extension "vector" is not available
ERROR tests/test_psycopg2.py - psycopg2.errors.FeatureNotSupported: extension "vector" is not available
ERROR tests/test_sqlmodel.py - sqlalchemy.exc.NotSupportedError: (psycopg2.errors.FeatureNotSupported) ext...
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 5 errors in 2.67s ===============================
stopping postgresql
waiting for server to shut down....2025-06-11 14:33:34.234 UTC [282] LOG:  received fast shutdown request
2025-06-11 14:33:34.235 UTC [282] LOG:  aborting any active transactions
2025-06-11 14:33:34.237 UTC [282] LOG:  background worker "logical replication launcher" (PID 288) exited with exit code 1
2025-06-11 14:33:34.238 UTC [283] LOG:  shutting down
2025-06-11 14:33:34.238 UTC [283] LOG:  checkpoint starting: shutdown immediate
2025-06-11 14:33:34.306 UTC [283] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.019 s, sync=0.049 s, total=0.069 s; sync files=308, longest=0.002 s, average=0.001 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915748, redo lsn=0/1915748
2025-06-11 14:33:34.322 UTC [282] LOG:  database system is shut down
 done
server stopped</pre>

---

This breaks `python3Packages.pgvector` it seems. Didn't investigate further, yet.
