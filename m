From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.anthropic: 0.35.0 -> 0.39.0
Date: Sat, 09 Nov 2024 19:53:43 +0000
Message-ID: <354808.c2466435581@nixpkgs.nixlore.dev>
In-Reply-To: <354808@nixpkgs.nixlore.dev>
References: <354808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354808#issuecomment-2466435581
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume the failure is https://github.com/NixOS/nixpkgs/issues/354334

Result of `nixpkgs-review pr 354808` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- dbx
- dbx.dist
- khoj
- khoj.dist

  4 packages failed to build:

- python311Packages.langgraph
- python311Packages.langgraph.dist
- python312Packages.langgraph
- python312Packages.langgraph.dist

  109 packages built:

- home-assistant-component-tests.anthropic
- mlflow-server
- mlflow-server.dist
- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
- python311Packages.anthropic
- python311Packages.anthropic.dist
- python311Packages.databricks-sdk
- python311Packages.databricks-sdk.dist
- python311Packages.instructor
- python311Packages.instructor.dist
- python311Packages.langchain
- python311Packages.langchain-aws
- python311Packages.langchain-aws.dist
- python311Packages.langchain-azure-dynamic-sessions
- python311Packages.langchain-azure-dynamic-sessions.dist
- python311Packages.langchain-chroma
- python311Packages.langchain-chroma.dist
- python311Packages.langchain-community
- python311Packages.langchain-community.dist
- python311Packages.langchain-core
- python311Packages.langchain-core.dist
- python311Packages.langchain-huggingface
- python311Packages.langchain-huggingface.dist
- python311Packages.langchain-mongodb
- python311Packages.langchain-mongodb.dist
- python311Packages.langchain-ollama
- python311Packages.langchain-ollama.dist
- python311Packages.langchain-openai
- python311Packages.langchain-openai.dist
- python311Packages.langchain-standard-tests
- python311Packages.langchain-standard-tests.dist
- python311Packages.langchain-text-splitters
- python311Packages.langchain-text-splitters.dist
- python311Packages.langchain.dist
- python311Packages.langgraph-checkpoint
- python311Packages.langgraph-checkpoint-duckdb
- python311Packages.langgraph-checkpoint-duckdb.dist
- python311Packages.langgraph-checkpoint-postgres
- python311Packages.langgraph-checkpoint-postgres.dist
- python311Packages.langgraph-checkpoint-sqlite
- python311Packages.langgraph-checkpoint-sqlite.dist
- python311Packages.langgraph-checkpoint.dist
- python311Packages.langsmith
- python311Packages.langsmith.dist
- python311Packages.mlflow
- python311Packages.mlflow.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python311Packages.mmengine
- python311Packages.mmengine.dist
- python311Packages.sagemaker
- python311Packages.sagemaker-mlflow
- python311Packages.sagemaker-mlflow.dist
- python311Packages.sagemaker.dist
- python312Packages.anthropic
- python312Packages.anthropic.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.langchain
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-standard-tests
- python312Packages.langchain-standard-tests.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain.dist
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-duckdb.dist
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langgraph-checkpoint-sqlite.dist
- python312Packages.langgraph-checkpoint.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.sagemaker
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.sagemaker.dist
- shell-gpt
- shell-gpt.dist
