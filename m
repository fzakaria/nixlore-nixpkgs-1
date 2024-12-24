From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312.opentelemetry-instrumentation: fix build
Date: Tue, 24 Dec 2024 14:22:34 +0000
Message-ID: <367915.c2561180084@nixpkgs.nixlore.dev>
In-Reply-To: <367915@nixpkgs.nixlore.dev>
References: <367915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367915#issuecomment-2561180084
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367915`

---
### `x86_64-linux`

  :fast_forward: 14 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist

  :x: 8 packages failed to build:

- open-webui
- open-webui.dist
- openllm
- openllm.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist

  :white_check_mark: 64 packages built:

- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.opentelemetry-instrumentation
- python312Packages.opentelemetry-instrumentation-aiohttp-client
- python312Packages.opentelemetry-instrumentation-aiohttp-client.dist
- python312Packages.opentelemetry-instrumentation-asgi
- python312Packages.opentelemetry-instrumentation-asgi.dist
- python312Packages.opentelemetry-instrumentation-botocore
- python312Packages.opentelemetry-instrumentation-botocore.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.opentelemetry-instrumentation-dbapi
- python312Packages.opentelemetry-instrumentation-dbapi.dist
- python312Packages.opentelemetry-instrumentation-django
- python312Packages.opentelemetry-instrumentation-django.dist
- python312Packages.opentelemetry-instrumentation-fastapi
- python312Packages.opentelemetry-instrumentation-fastapi.dist
- python312Packages.opentelemetry-instrumentation-flask
- python312Packages.opentelemetry-instrumentation-flask.dist
- python312Packages.opentelemetry-instrumentation-grpc
- python312Packages.opentelemetry-instrumentation-grpc.dist
- python312Packages.opentelemetry-instrumentation-logging
- python312Packages.opentelemetry-instrumentation-logging.dist
- python312Packages.opentelemetry-instrumentation-psycopg2
- python312Packages.opentelemetry-instrumentation-psycopg2.dist
- python312Packages.opentelemetry-instrumentation-redis
- python312Packages.opentelemetry-instrumentation-redis.dist
- python312Packages.opentelemetry-instrumentation-requests
- python312Packages.opentelemetry-instrumentation-requests.dist
- python312Packages.opentelemetry-instrumentation-wsgi
- python312Packages.opentelemetry-instrumentation-wsgi.dist
- python312Packages.opentelemetry-instrumentation.dist
- python312Packages.opentelemetry-util-http
- python312Packages.opentelemetry-util-http.dist
- python313Packages.opentelemetry-instrumentation
- python313Packages.opentelemetry-instrumentation-aiohttp-client
- python313Packages.opentelemetry-instrumentation-aiohttp-client.dist
- python313Packages.opentelemetry-instrumentation-asgi
- python313Packages.opentelemetry-instrumentation-asgi.dist
- python313Packages.opentelemetry-instrumentation-botocore
- python313Packages.opentelemetry-instrumentation-botocore.dist
- python313Packages.opentelemetry-instrumentation-dbapi
- python313Packages.opentelemetry-instrumentation-dbapi.dist
- python313Packages.opentelemetry-instrumentation-django
- python313Packages.opentelemetry-instrumentation-django.dist
- python313Packages.opentelemetry-instrumentation-fastapi
- python313Packages.opentelemetry-instrumentation-fastapi.dist
- python313Packages.opentelemetry-instrumentation-flask
- python313Packages.opentelemetry-instrumentation-flask.dist
- python313Packages.opentelemetry-instrumentation-grpc
- python313Packages.opentelemetry-instrumentation-grpc.dist
- python313Packages.opentelemetry-instrumentation-logging
- python313Packages.opentelemetry-instrumentation-logging.dist
- python313Packages.opentelemetry-instrumentation-psycopg2
- python313Packages.opentelemetry-instrumentation-psycopg2.dist
- python313Packages.opentelemetry-instrumentation-redis
- python313Packages.opentelemetry-instrumentation-redis.dist
- python313Packages.opentelemetry-instrumentation-requests
- python313Packages.opentelemetry-instrumentation-requests.dist
- python313Packages.opentelemetry-instrumentation-wsgi
- python313Packages.opentelemetry-instrumentation-wsgi.dist
- python313Packages.opentelemetry-instrumentation.dist
- python313Packages.opentelemetry-util-http
- python313Packages.opentelemetry-util-http.dist

---
### `aarch64-linux`

  :fast_forward: 18 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist

  :x: 4 packages failed to build:

- openllm
- openllm.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist

  :white_check_mark: 62 packages built:

- python312Packages.opentelemetry-instrumentation
- python312Packages.opentelemetry-instrumentation-aiohttp-client
- python312Packages.opentelemetry-instrumentation-aiohttp-client.dist
- python312Packages.opentelemetry-instrumentation-asgi
- python312Packages.opentelemetry-instrumentation-asgi.dist
- python312Packages.opentelemetry-instrumentation-botocore
- python312Packages.opentelemetry-instrumentation-botocore.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.opentelemetry-instrumentation-dbapi
- python312Packages.opentelemetry-instrumentation-dbapi.dist
- python312Packages.opentelemetry-instrumentation-django
- python312Packages.opentelemetry-instrumentation-django.dist
- python312Packages.opentelemetry-instrumentation-fastapi
- python312Packages.opentelemetry-instrumentation-fastapi.dist
- python312Packages.opentelemetry-instrumentation-flask
- python312Packages.opentelemetry-instrumentation-flask.dist
- python312Packages.opentelemetry-instrumentation-grpc
- python312Packages.opentelemetry-instrumentation-grpc.dist
- python312Packages.opentelemetry-instrumentation-logging
- python312Packages.opentelemetry-instrumentation-logging.dist
- python312Packages.opentelemetry-instrumentation-psycopg2
- python312Packages.opentelemetry-instrumentation-psycopg2.dist
- python312Packages.opentelemetry-instrumentation-redis
- python312Packages.opentelemetry-instrumentation-redis.dist
- python312Packages.opentelemetry-instrumentation-requests
- python312Packages.opentelemetry-instrumentation-requests.dist
- python312Packages.opentelemetry-instrumentation-wsgi
- python312Packages.opentelemetry-instrumentation-wsgi.dist
- python312Packages.opentelemetry-instrumentation.dist
- python312Packages.opentelemetry-util-http
- python312Packages.opentelemetry-util-http.dist
- python313Packages.opentelemetry-instrumentation
- python313Packages.opentelemetry-instrumentation-aiohttp-client
- python313Packages.opentelemetry-instrumentation-aiohttp-client.dist
- python313Packages.opentelemetry-instrumentation-asgi
- python313Packages.opentelemetry-instrumentation-asgi.dist
- python313Packages.opentelemetry-instrumentation-botocore
- python313Packages.opentelemetry-instrumentation-botocore.dist
- python313Packages.opentelemetry-instrumentation-dbapi
- python313Packages.opentelemetry-instrumentation-dbapi.dist
- python313Packages.opentelemetry-instrumentation-django
- python313Packages.opentelemetry-instrumentation-django.dist
- python313Packages.opentelemetry-instrumentation-fastapi
- python313Packages.opentelemetry-instrumentation-fastapi.dist
- python313Packages.opentelemetry-instrumentation-flask
- python313Packages.opentelemetry-instrumentation-flask.dist
- python313Packages.opentelemetry-instrumentation-grpc
- python313Packages.opentelemetry-instrumentation-grpc.dist
- python313Packages.opentelemetry-instrumentation-logging
- python313Packages.opentelemetry-instrumentation-logging.dist
- python313Packages.opentelemetry-instrumentation-psycopg2
- python313Packages.opentelemetry-instrumentation-psycopg2.dist
- python313Packages.opentelemetry-instrumentation-redis
- python313Packages.opentelemetry-instrumentation-redis.dist
- python313Packages.opentelemetry-instrumentation-requests
- python313Packages.opentelemetry-instrumentation-requests.dist
- python313Packages.opentelemetry-instrumentation-wsgi
- python313Packages.opentelemetry-instrumentation-wsgi.dist
- python313Packages.opentelemetry-instrumentation.dist
- python313Packages.opentelemetry-util-http
- python313Packages.opentelemetry-util-http.dist

---
### `x86_64-darwin`

  :fast_forward: 16 packages marked as broken and skipped:

- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist

  :x: 16 packages failed to build:

- openllm
- openllm.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.opentelemetry-instrumentation-grpc
- python312Packages.opentelemetry-instrumentation-grpc.dist
- python312Packages.opentelemetry-instrumentation-requests
- python312Packages.opentelemetry-instrumentation-requests.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.opentelemetry-instrumentation-grpc
- python313Packages.opentelemetry-instrumentation-grpc.dist
- python313Packages.opentelemetry-instrumentation-requests
- python313Packages.opentelemetry-instrumentation-requests.dist

  :white_check_mark: 54 packages built:

- python312Packages.opentelemetry-instrumentation
- python312Packages.opentelemetry-instrumentation-aiohttp-client
- python312Packages.opentelemetry-instrumentation-aiohttp-client.dist
- python312Packages.opentelemetry-instrumentation-asgi
- python312Packages.opentelemetry-instrumentation-asgi.dist
- python312Packages.opentelemetry-instrumentation-botocore
- python312Packages.opentelemetry-instrumentation-botocore.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.opentelemetry-instrumentation-dbapi
- python312Packages.opentelemetry-instrumentation-dbapi.dist
- python312Packages.opentelemetry-instrumentation-django
- python312Packages.opentelemetry-instrumentation-django.dist
- python312Packages.opentelemetry-instrumentation-fastapi
- python312Packages.opentelemetry-instrumentation-fastapi.dist
- python312Packages.opentelemetry-instrumentation-flask
- python312Packages.opentelemetry-instrumentation-flask.dist
- python312Packages.opentelemetry-instrumentation-logging
- python312Packages.opentelemetry-instrumentation-logging.dist
- python312Packages.opentelemetry-instrumentation-psycopg2
- python312Packages.opentelemetry-instrumentation-psycopg2.dist
- python312Packages.opentelemetry-instrumentation-redis
- python312Packages.opentelemetry-instrumentation-redis.dist
- python312Packages.opentelemetry-instrumentation-wsgi
- python312Packages.opentelemetry-instrumentation-wsgi.dist
- python312Packages.opentelemetry-instrumentation.dist
- python312Packages.opentelemetry-util-http
- python312Packages.opentelemetry-util-http.dist
- python313Packages.opentelemetry-instrumentation
- python313Packages.opentelemetry-instrumentation-aiohttp-client
- python313Packages.opentelemetry-instrumentation-aiohttp-client.dist
- python313Packages.opentelemetry-instrumentation-asgi
- python313Packages.opentelemetry-instrumentation-asgi.dist
- python313Packages.opentelemetry-instrumentation-botocore
- python313Packages.opentelemetry-instrumentation-botocore.dist
- python313Packages.opentelemetry-instrumentation-dbapi
- python313Packages.opentelemetry-instrumentation-dbapi.dist
- python313Packages.opentelemetry-instrumentation-django
- python313Packages.opentelemetry-instrumentation-django.dist
- python313Packages.opentelemetry-instrumentation-fastapi
- python313Packages.opentelemetry-instrumentation-fastapi.dist
- python313Packages.opentelemetry-instrumentation-flask
- python313Packages.opentelemetry-instrumentation-flask.dist
- python313Packages.opentelemetry-instrumentation-logging
- python313Packages.opentelemetry-instrumentation-logging.dist
- python313Packages.opentelemetry-instrumentation-psycopg2
- python313Packages.opentelemetry-instrumentation-psycopg2.dist
- python313Packages.opentelemetry-instrumentation-redis
- python313Packages.opentelemetry-instrumentation-redis.dist
- python313Packages.opentelemetry-instrumentation-wsgi
- python313Packages.opentelemetry-instrumentation-wsgi.dist
- python313Packages.opentelemetry-instrumentation.dist
- python313Packages.opentelemetry-util-http
- python313Packages.opentelemetry-util-http.dist

---
### `aarch64-darwin`

  :fast_forward: 14 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist

  :x: 14 packages failed to build:

- open-webui
- open-webui.dist
- openllm
- openllm.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.opentelemetry-instrumentation-requests
- python312Packages.opentelemetry-instrumentation-requests.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.opentelemetry-instrumentation-requests
- python313Packages.opentelemetry-instrumentation-requests.dist

  :white_check_mark: 58 packages built:

- python312Packages.opentelemetry-instrumentation
- python312Packages.opentelemetry-instrumentation-aiohttp-client
- python312Packages.opentelemetry-instrumentation-aiohttp-client.dist
- python312Packages.opentelemetry-instrumentation-asgi
- python312Packages.opentelemetry-instrumentation-asgi.dist
- python312Packages.opentelemetry-instrumentation-botocore
- python312Packages.opentelemetry-instrumentation-botocore.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.opentelemetry-instrumentation-dbapi
- python312Packages.opentelemetry-instrumentation-dbapi.dist
- python312Packages.opentelemetry-instrumentation-django
- python312Packages.opentelemetry-instrumentation-django.dist
- python312Packages.opentelemetry-instrumentation-fastapi
- python312Packages.opentelemetry-instrumentation-fastapi.dist
- python312Packages.opentelemetry-instrumentation-flask
- python312Packages.opentelemetry-instrumentation-flask.dist
- python312Packages.opentelemetry-instrumentation-grpc
- python312Packages.opentelemetry-instrumentation-grpc.dist
- python312Packages.opentelemetry-instrumentation-logging
- python312Packages.opentelemetry-instrumentation-logging.dist
- python312Packages.opentelemetry-instrumentation-psycopg2
- python312Packages.opentelemetry-instrumentation-psycopg2.dist
- python312Packages.opentelemetry-instrumentation-redis
- python312Packages.opentelemetry-instrumentation-redis.dist
- python312Packages.opentelemetry-instrumentation-wsgi
- python312Packages.opentelemetry-instrumentation-wsgi.dist
- python312Packages.opentelemetry-instrumentation.dist
- python312Packages.opentelemetry-util-http
- python312Packages.opentelemetry-util-http.dist
- python313Packages.opentelemetry-instrumentation
- python313Packages.opentelemetry-instrumentation-aiohttp-client
- python313Packages.opentelemetry-instrumentation-aiohttp-client.dist
- python313Packages.opentelemetry-instrumentation-asgi
- python313Packages.opentelemetry-instrumentation-asgi.dist
- python313Packages.opentelemetry-instrumentation-botocore
- python313Packages.opentelemetry-instrumentation-botocore.dist
- python313Packages.opentelemetry-instrumentation-dbapi
- python313Packages.opentelemetry-instrumentation-dbapi.dist
- python313Packages.opentelemetry-instrumentation-django
- python313Packages.opentelemetry-instrumentation-django.dist
- python313Packages.opentelemetry-instrumentation-fastapi
- python313Packages.opentelemetry-instrumentation-fastapi.dist
- python313Packages.opentelemetry-instrumentation-flask
- python313Packages.opentelemetry-instrumentation-flask.dist
- python313Packages.opentelemetry-instrumentation-grpc
- python313Packages.opentelemetry-instrumentation-grpc.dist
- python313Packages.opentelemetry-instrumentation-logging
- python313Packages.opentelemetry-instrumentation-logging.dist
- python313Packages.opentelemetry-instrumentation-psycopg2
- python313Packages.opentelemetry-instrumentation-psycopg2.dist
- python313Packages.opentelemetry-instrumentation-redis
- python313Packages.opentelemetry-instrumentation-redis.dist
- python313Packages.opentelemetry-instrumentation-wsgi
- python313Packages.opentelemetry-instrumentation-wsgi.dist
- python313Packages.opentelemetry-instrumentation.dist
- python313Packages.opentelemetry-util-http
- python313Packages.opentelemetry-util-http.dist
