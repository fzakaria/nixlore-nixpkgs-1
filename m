From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-core: 0.3.59 -> 0.3.60
Date: Mon, 19 May 2025 13:37:16 +0000
Message-ID: <408681.c2891069950@nixpkgs.nixlore.dev>
In-Reply-To: <408681@nixpkgs.nixlore.dev>
References: <408681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408681#issuecomment-2891069950
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408681`
Commit: `854f73bf8fd267d342ddc9fc0a29a19b1b04d26e`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- khoj
- khoj.dist

  :x: 6 packages failed to build:

- open-webui
- open-webui.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist

  :white_check_mark: 116 packages built:

- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langgraph-checkpoint-sqlite.dist
- python312Packages.langgraph-checkpoint.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-text-splitters
- python313Packages.langchain-text-splitters.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- khoj
- khoj.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist

  :x: 4 packages failed to build:

- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist

  :white_check_mark: 114 packages built:

- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langgraph-checkpoint-sqlite.dist
- python312Packages.langgraph-checkpoint.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-text-splitters
- python313Packages.langchain-text-splitters.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist

---
### `x86_64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- khoj
- khoj.dist
- open-webui
- open-webui.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist

  :x: 4 packages failed to build:

- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist

  :white_check_mark: 114 packages built:

- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langgraph-checkpoint-sqlite.dist
- python312Packages.langgraph-checkpoint.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-text-splitters
- python313Packages.langchain-text-splitters.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist

---
### `aarch64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- khoj
- khoj.dist
- open-webui
- open-webui.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist

  :x: 4 packages failed to build:

- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist

  :white_check_mark: 114 packages built:

- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langgraph-checkpoint-sqlite.dist
- python312Packages.langgraph-checkpoint.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-text-splitters
- python313Packages.langchain-text-splitters.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist

---

Error logs: `x86_64-linux`

python312Packages.langchain-community
<pre>FAILED tests/unit_tests/test_cache.py::test_llm_caching_async[get_sqlite_cache] - AssertionError: assert '' == 'Cached test response'

  - Cached test response
== 2 failed, 1071 passed, 685 skipped, 1 deselected, 1107 warnings in 11.41s ===
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError('HTTPSConnectionPool(host=\'api.smith.langchain.com\', port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7ffff4bfd6d0>: Failed to resolve \'api.smith.langchain.com\' ([Errno -3] Temporary failure in name resolution)"))'))
Content-Length: 181697
API Key: foooo
post: trace=2b76d6bc-dba1-4e23-b6d0-6367a851291b,id=2b76d6bc-dba1-4e23-b6d0-6367a851291b; trace=2b76d6bc-dba1-4e23-b6d0-6367a851291b,id=212b6eae-47ac-498b-8bda-46f4105d896d; trace=2b76d6bc-dba1-4e23-b6d0-6367a851291b,id=c6702f7a-f343-407b-9871-7c740fcb7130; trace=2b76d6bc-dba1-4e23-b6d0-6367a851291b,id=0e45f497-a410-4ed3-b965-08283184ddeb; trace=2b76d6bc-dba1-4e23-b6d0-6367a851291b,id=781e3d8d-df31-4640-969a-db49d556303b; trace=17445301-d2e9-44c0-ab43-235c629e8bd1,id=17445301-d2e9-44c0-ab43-235c629e8bd1; trace=17445301-d2e9-44c0-ab43-235c629e8bd1,id=731610cd-f639-4c00-8690-d8e1205d08cd; trace=17445301-d2e9-44c0-ab43-235c629e8bd1,id=d1f84039-6029-4866-b701-48b7fbe95f27; trace=17445301-d2e9-44c0-ab43-235c629e8bd1,id=8dfe9f98-6e22-4e86-a298-fb0b9cbab5cb; trace=17445301-d2e9-44c0-ab43-235c629e8bd1,id=6cd24908-a6a6-47e9-afdd-6f70a1a14261; trace=ca5e62a7-dfba-4bb3-a57e-50375831673b,id=ca5e62a7-dfba-4bb3-a57e-50375831673b; trace=ca5e62a7-dfba-4bb3-a57e-50375831673b,id=26063891-adb8-4b7e-a43a-4ca716774f4f; trace=ca5e62a7-dfba-4bb3-a57e-50375831673b,id=22c0070b-60ba-4265-bd95-79f29583cb66; trace=98d839eb-fac3-4225-bbd9-fac973e43213,id=98d839eb-fac3-4225-bbd9-fac973e43213; trace=98d839eb-fac3-4225-bbd9-fac973e43213,id=f6bbc7d2-f78a-4105-ac81-3993f8c1135f; trace=98d839eb-fac3-4225-bbd9-fac973e43213,id=ccc0806a-395d-434d-b146-15226065806e; trace=f9b70361-3957-43e0-b8fc-664b64e0b011,id=f9b70361-3957-43e0-b8fc-664b64e0b011; trace=f9b70361-3957-43e0-b8fc-664b64e0b011,id=53e74b29-0981-4606-84b8-620438a44321; trace=1034f4bd-aa7c-484b-ae96-e66144960aff,id=1034f4bd-aa7c-484b-ae96-e66144960aff; trace=1034f4bd-aa7c-484b-ae96-e66144960aff,id=62586924-cfcd-4fd7-92d5-c0343b088cf9; trace=1034f4bd-aa7c-484b-ae96-e66144960aff,id=45154b1e-cffc-487b-acf2-c65fc6396270; trace=1f5faa75-422b-4694-b516-2a8fbeef996a,id=1f5faa75-422b-4694-b516-2a8fbeef996a; trace=1f5faa75-422b-4694-b516-2a8fbeef996a,id=84247cb4-2476-43a2-ab93-d80418a83d10; trace=7165695e-e41e-4fc9-94b5-f44eb3055ab3,id=7165695e-e41e-4fc9-94b5-f44eb3055ab3; trace=ad7541c9-414f-449f-b089-587c1fbab08d,id=ad7541c9-414f-449f-b089-587c1fbab08d; trace=ad7541c9-414f-449f-b089-587c1fbab08d,id=4dba6dff-b237-4de6-ace0-7da2ce00db12; trace=69c351b2-abe1-4a57-b75b-524e1d3dcc03,id=69c351b2-abe1-4a57-b75b-524e1d3dcc03; trace=69c351b2-abe1-4a57-b75b-524e1d3dcc03,id=0cb5036f-3c9f-41f5-91de-ceba4bbdaae3; trace=bab62313-3d05-487b-8ca3-aa1de7d5c403,id=bab62313-3d05-487b-8ca3-aa1de7d5c403; trace=bab62313-3d05-487b-8ca3-aa1de7d5c403,id=8a6d4117-b491-4166-b840-5e2a13e00330; trace=f8beb99a-3079-4069-a60d-348a6e9a5df5,id=f8beb99a-3079-4069-a60d-348a6e9a5df5; trace=f8beb99a-3079-4069-a60d-348a6e9a5df5,id=5d4a8dd6-4bdb-46ce-b066-2bbfa1172326; trace=99c68fdb-7b32-4810-8f27-9b5110d6b3d1,id=99c68fdb-7b32-4810-8f27-9b5110d6b3d1; trace=99c68fdb-7b32-4810-8f27-9b5110d6b3d1,id=f493cb10-c981-4dfe-b151-8a2577c108dc; trace=99c68fdb-7b32-4810-8f27-9b5110d6b3d1,id=05ae7b63-6959-4158-a3d2-965fb009a87d; trace=99c68fdb-7b32-4810-8f27-9b5110d6b3d1,id=ad5498af-84a5-4695-bbd6-d10c00b626a3; trace=99c68fdb-7b32-4810-8f27-9b5110d6b3d1,id=09c7907b-5213-421c-8821-ac0d830642ca; trace=682dc33a-afe0-4d32-8906-354d1408049d,id=682dc33a-afe0-4d32-8906-354d1408049d; trace=682dc33a-afe0-4d32-8906-354d1408049d,id=c76e2ae4-f3b2-447e-b1b9-e9d9f0002a44; trace=682dc33a-afe0-4d32-8906-354d1408049d,id=8c54da93-6bb7-4bf7-9ba6-1b876985da5f; trace=682dc33a-afe0-4d32-8906-354d1408049d,id=780db2ef-a045-435a-91ae-c6d67a64a92d; trace=682dc33a-afe0-4d32-8906-354d1408049d,id=03b35b18-083f-4527-8d21-1a9074fdfb18; trace=283a915f-4050-49dd-9a44-ed174613a5f4,id=283a915f-4050-49dd-9a44-ed174613a5f4; trace=283a915f-4050-49dd-9a44-ed174613a5f4,id=2432e659-1ade-4f79-8fea-c3635ff2373b; trace=283a915f-4050-49dd-9a44-ed174613a5f4,id=3341243c-301f-4d96-88d4-a50e450f4b36; trace=283a915f-4050-49dd-9a44-ed174613a5f4,id=e18f5d7b-272e-4ed4-ba50-9d2c65e972a8; trace=283a915f-4050-49dd-9a44-ed174613a5f4,id=17069cdc-3bc6-4995-a9eb-2a2be95cb01b
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError('HTTPSConnectionPool(host=\'api.smith.langchain.com\', port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7fff1b3d3bc0>: Failed to resolve \'api.smith.langchain.com\' ([Errno -3] Temporary failure in name resolution)"))'))
Content-Length: 92900
API Key: foooo
post: trace=596b738a-4388-4652-8113-8a51459b9425,id=596b738a-4388-4652-8113-8a51459b9425; trace=a3ca60bf-8008-4ae0-82dc-e09e258ffc6b,id=a3ca60bf-8008-4ae0-82dc-e09e258ffc6b; trace=6f52c485-abd0-4fec-a228-efffd3bb2862,id=6f52c485-abd0-4fec-a228-efffd3bb2862; trace=4c98b956-da29-47ae-8cbd-183e62cafc9a,id=4c98b956-da29-47ae-8cbd-183e62cafc9a; trace=c530acde-9d09-4991-a590-c3617b2fc1a0,id=c530acde-9d09-4991-a590-c3617b2fc1a0; trace=52cb6644-2f53-45a1-b374-9b7b673b6592,id=52cb6644-2f53-45a1-b374-9b7b673b6592; trace=f0700ac3-4270-4ee9-b115-532511ce5b05,id=f0700ac3-4270-4ee9-b115-532511ce5b05; trace=eaa60c54-4dc9-4f8c-9198-7aa93fb0ab46,id=eaa60c54-4dc9-4f8c-9198-7aa93fb0ab46; trace=41c0075e-01e9-40af-aaee-a92c7fb0af36,id=41c0075e-01e9-40af-aaee-a92c7fb0af36; trace=d8e2d003-db5d-415d-a694-584d5730e199,id=d8e2d003-db5d-415d-a694-584d5730e199; trace=6179140e-739a-40fa-a44d-87b9c7da1117,id=6179140e-739a-40fa-a44d-87b9c7da1117; trace=eb7836cf-64e4-4c69-b7d3-b3f9db17acc2,id=eb7836cf-64e4-4c69-b7d3-b3f9db17acc2; trace=f898ce64-a783-48d5-bdf6-a4d03660c927,id=f898ce64-a783-48d5-bdf6-a4d03660c927; trace=6154dfdc-2b2b-421f-acd9-0cfbbc7cd39b,id=6154dfdc-2b2b-421f-acd9-0cfbbc7cd39b; trace=a84dea48-d447-4cb9-a140-ec5e7a412f72,id=a84dea48-d447-4cb9-a140-ec5e7a412f72; trace=3bcd54cf-09c4-4696-9159-ca825bf05fb6,id=3bcd54cf-09c4-4696-9159-ca825bf05fb6; trace=f295813e-81e7-498f-af66-6da403712f37,id=f295813e-81e7-498f-af66-6da403712f37; trace=7bf9e356-f384-4b70-a1d2-89c4f1a8c7ba,id=7bf9e356-f384-4b70-a1d2-89c4f1a8c7ba; trace=e6b0d65f-13d3-4b1b-b25c-aa700c29763a,id=e6b0d65f-13d3-4b1b-b25c-aa700c29763a; trace=a2fc0f8c-37d3-494d-8795-f5d56b5a66a0,id=a2fc0f8c-37d3-494d-8795-f5d56b5a66a0; trace=37e949b3-4671-461b-a5f7-5a75641b0326,id=37e949b3-4671-461b-a5f7-5a75641b0326; trace=573c3613-d5f4-4951-a252-789e566416a7,id=573c3613-d5f4-4951-a252-789e566416a7; trace=ae6448b7-8b1a-4f0d-a788-f88caf14f6d2,id=ae6448b7-8b1a-4f0d-a788-f88caf14f6d2; trace=7c9863b3-1943-4f9e-a05c-f3d81d92dbbe,id=7c9863b3-1943-4f9e-a05c-f3d81d92dbbe; trace=36e0428e-987c-4e3a-920d-b9671608f808,id=36e0428e-987c-4e3a-920d-b9671608f808; trace=564e1e9e-03f9-4e22-b943-222446a1e586,id=564e1e9e-03f9-4e22-b943-222446a1e586; trace=78f9bc16-da56-4a4c-812a-e18ff17f9379,id=78f9bc16-da56-4a4c-812a-e18ff17f9379; trace=94f859b3-6338-41ee-a662-b6cf2b0de6ed,id=94f859b3-6338-41ee-a662-b6cf2b0de6ed; trace=2c103eff-2f7c-4537-8711-67e6cc8f4db0,id=2c103eff-2f7c-4537-8711-67e6cc8f4db0; trace=9623cfb3-8441-4930-9ca2-72355ea18dad,id=9623cfb3-8441-4930-9ca2-72355ea18dad; trace=2a8a1a44-9494-474c-a99b-8dd8ad7ff30d,id=2a8a1a44-9494-474c-a99b-8dd8ad7ff30d; trace=2526e039-88f7-425d-9613-8416a296e67a,id=2526e039-88f7-425d-9613-8416a296e67a; trace=597b8be5-98ba-4872-989e-b44eeee04cda,id=597b8be5-98ba-4872-989e-b44eeee04cda; trace=05d7a127-4396-4837-868a-103000a52ece,id=05d7a127-4396-4837-868a-103000a52ece; trace=d4efcd8a-f469-4d96-b3bd-47a8011d6936,id=d4efcd8a-f469-4d96-b3bd-47a8011d6936; trace=e738609d-bd5e-40f2-8cb7-a6871fc0928f,id=e738609d-bd5e-40f2-8cb7-a6871fc0928f; trace=59ae75d9-1293-432d-ac0a-27a6d08ac79c,id=59ae75d9-1293-432d-ac0a-27a6d08ac79c; trace=a623305e-4639-4b6b-8c63-c6273f42d626,id=a623305e-4639-4b6b-8c63-c6273f42d626; trace=79eb0501-6793-4085-bbde-f34eb0eec4bc,id=79eb0501-6793-4085-bbde-f34eb0eec4bc; trace=de126da3-451a-4c57-9eab-d7887bfe18b3,id=de126da3-451a-4c57-9eab-d7887bfe18b3; trace=ff60bb16-bb50-4070-a73e-2994adcbe872,id=ff60bb16-bb50-4070-a73e-2994adcbe872; trace=273d33c0-717e-42aa-bc60-c0fb02e6b83c,id=273d33c0-717e-42aa-bc60-c0fb02e6b83c; trace=514fc0ad-c13f-4f8c-b3bd-7cb7c0d0d7f2,id=514fc0ad-c13f-4f8c-b3bd-7cb7c0d0d7f2; trace=36c28e05-f031-4096-b6a2-7f0dbce4052a,id=36c28e05-f031-4096-b6a2-7f0dbce4052a; trace=bf457809-49f4-4b80-8239-7baf1e1f8d2f,id=bf457809-49f4-4b80-8239-7baf1e1f8d2f; trace=64592a29-d4dc-47c9-89aa-44cc02e14a9c,id=64592a29-d4dc-47c9-89aa-44cc02e14a9c; trace=f4c12834-4943-4fcb-8b4f-21b1670bac38,id=f4c12834-4943-4fcb-8b4f-21b1670bac38; trace=bfa29830-bec0-49e0-aeb9-94bf1e27a7b6,id=bfa29830-bec0-49e0-aeb9-94bf1e27a7b6; trace=1e37b175-88b0-447c-8e69-8dd0fed86898,id=1e37b175-88b0-447c-8e69-8dd0fed86898; trace=ea864f0f-2d46-4685-94a6-bece1d420591,id=ea864f0f-2d46-4685-94a6-bece1d420591
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError('HTTPSConnectionPool(host=\'api.smith.langchain.com\', port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7fff2a563470>: Failed to resolve \'api.smith.langchain.com\' ([Errno -3] Temporary failure in name resolution)"))'))
Content-Length: 53296
API Key: foooo
post: trace=751656c3-5d5f-4cf1-a5d6-cd459ac96028,id=751656c3-5d5f-4cf1-a5d6-cd459ac96028; trace=99aea8e8-d0c6-4959-8e05-eef205e7deb5,id=99aea8e8-d0c6-4959-8e05-eef205e7deb5; trace=09dc51cd-bf63-4b37-8f11-63444f3f4a00,id=09dc51cd-bf63-4b37-8f11-63444f3f4a00; trace=b413b399-feb9-460e-b1a6-79696bc92d30,id=b413b399-feb9-460e-b1a6-79696bc92d30; trace=973691ad-5cb4-46ae-804c-5218c46f259a,id=973691ad-5cb4-46ae-804c-5218c46f259a; trace=4bdc5355-fc00-4839-bf54-ae78a535eb87,id=4bdc5355-fc00-4839-bf54-ae78a535eb87; trace=7c4c5512-0348-41c9-a04b-93401df14a85,id=7c4c5512-0348-41c9-a04b-93401df14a85; trace=be1e666a-d544-49f3-9b7b-f915df2945dd,id=be1e666a-d544-49f3-9b7b-f915df2945dd; trace=ca5b701e-763d-4423-bdf8-d0960bbd8334,id=ca5b701e-763d-4423-bdf8-d0960bbd8334; trace=391dfa99-27de-49a2-ab5b-c88d205d7ded,id=391dfa99-27de-49a2-ab5b-c88d205d7ded; trace=855ee37f-72a3-48bc-9855-3a780162ca23,id=855ee37f-72a3-48bc-9855-3a780162ca23; trace=45a2512b-cc69-4deb-b2a5-a6b54b679852,id=45a2512b-cc69-4deb-b2a5-a6b54b679852; trace=24bda918-03c6-4db6-b687-bf3c33a5c41c,id=24bda918-03c6-4db6-b687-bf3c33a5c41c; trace=98e459cd-07fe-4067-9378-a4f275c608c9,id=98e459cd-07fe-4067-9378-a4f275c608c9; trace=17e0006e-fb61-4230-9905-cace2c34721b,id=17e0006e-fb61-4230-9905-cace2c34721b; trace=aff78dc1-a2d2-414e-8bf0-b5eabbedb6dd,id=aff78dc1-a2d2-414e-8bf0-b5eabbedb6dd; trace=165af786-d934-4684-b93f-1cabf74f3a59,id=165af786-d934-4684-b93f-1cabf74f3a59; trace=90e7cdd4-fb5e-4dd0-87f3-a8022afab8b0,id=90e7cdd4-fb5e-4dd0-87f3-a8022afab8b0; trace=5bc0761b-bbaa-452f-99e1-e506b367fcfa,id=5bc0761b-bbaa-452f-99e1-e506b367fcfa; trace=1a8bab9f-73c5-4fb3-a94d-e5978db8089d,id=1a8bab9f-73c5-4fb3-a94d-e5978db8089d; trace=090cc89b-5c70-4f0c-9d10-4bde90a78cea,id=090cc89b-5c70-4f0c-9d10-4bde90a78cea; trace=11dac6b7-37d2-4276-ad03-1c92188df560,id=11dac6b7-37d2-4276-ad03-1c92188df560; trace=5d21ce28-6296-4d48-98f3-53f1c59ed251,id=5d21ce28-6296-4d48-98f3-53f1c59ed251; trace=79fafb04-c003-4b5f-831f-d12593917d2e,id=79fafb04-c003-4b5f-831f-d12593917d2e; trace=4ede9617-c289-4a67-9239-1d5e958d8b9d,id=4ede9617-c289-4a67-9239-1d5e958d8b9d; trace=eca94b45-cbbd-4a81-ac50-6dfeb798589a,id=eca94b45-cbbd-4a81-ac50-6dfeb798589a; trace=c965ea64-dc38-4401-b2d7-1edf32c99610,id=c965ea64-dc38-4401-b2d7-1edf32c99610; trace=071d9d60-b6c5-47e9-93ea-3b4dcff36da7,id=071d9d60-b6c5-47e9-93ea-3b4dcff36da7; trace=dcad8b61-a837-48be-9ac8-042559bea2d1,id=dcad8b61-a837-48be-9ac8-042559bea2d1; trace=38c1da1c-e75d-4cc9-8940-efcd7208be5f,id=38c1da1c-e75d-4cc9-8940-efcd7208be5f; trace=bbd89e83-3807-47e3-999f-e0d2c420fe61,id=bbd89e83-3807-47e3-999f-e0d2c420fe61; trace=4af0f22c-e9a0-490a-bc41-247101d9004b,id=4af0f22c-e9a0-490a-bc41-247101d9004b; trace=5269a0d4-087c-481e-9baa-18d4c4c0c3da,id=5269a0d4-087c-481e-9baa-18d4c4c0c3da; trace=5481d75e-2cc4-442c-9588-a7a01cf7d261,id=5481d75e-2cc4-442c-9588-a7a01cf7d261; trace=6fadcaa7-7a47-4a7a-8714-450657b714b7,id=6fadcaa7-7a47-4a7a-8714-450657b714b7; trace=01bb4adc-7f1c-48ae-8f3c-9001a9eb4460,id=01bb4adc-7f1c-48ae-8f3c-9001a9eb4460; trace=9d4d3ddd-7ecc-4236-bbc6-e9d5eca1b847,id=9d4d3ddd-7ecc-4236-bbc6-e9d5eca1b847; trace=909f1b6c-aa75-4f10-91bc-b26dc5e25212,id=909f1b6c-aa75-4f10-91bc-b26dc5e25212; trace=d5d25030-d843-40ad-a522-4825490cda36,id=d5d25030-d843-40ad-a522-4825490cda36; trace=6a53d2dd-4f5a-42f8-ba00-6d507e426bbc,id=6a53d2dd-4f5a-42f8-ba00-6d507e426bbc; trace=dce392ee-35ba-4278-84c8-cb963fbc42b2,id=dce392ee-35ba-4278-84c8-cb963fbc42b2; trace=f8e46551-da4f-41c3-98fb-c78330809b3d,id=f8e46551-da4f-41c3-98fb-c78330809b3d; trace=74de2e0b-f948-4dbb-8677-6364ce6012a1,id=74de2e0b-f948-4dbb-8677-6364ce6012a1; trace=e3074c3d-9182-49a5-b611-16259f483992,id=e3074c3d-9182-49a5-b611-16259f483992; trace=8e3b48b0-cf96-4517-8312-5257f86b8c8c,id=8e3b48b0-cf96-4517-8312-5257f86b8c8c; trace=4a37ca1f-2e8b-43a6-ac76-843ba300ba42,id=4a37ca1f-2e8b-43a6-ac76-843ba300ba42; trace=842db4e9-fa8e-4134-a9e3-fba434cf2363,id=842db4e9-fa8e-4134-a9e3-fba434cf2363; trace=72bd7c9a-61f2-4360-a6aa-fc17eae7f5bf,id=72bd7c9a-61f2-4360-a6aa-fc17eae7f5bf; trace=4a625443-013a-433b-b5a0-76a2867a9ab7,id=4a625443-013a-433b-b5a0-76a2867a9ab7; trace=09befcd2-d517-464a-be9b-dd86549ebd7f,id=09befcd2-d517-464a-be9b-dd86549ebd7f
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError('HTTPSConnectionPool(host=\'api.smith.langchain.com\', port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7ffff66e8c20>: Failed to resolve \'api.smith.langchain.com\' ([Errno -3] Temporary failure in name resolution)"))'))
Content-Length: 5918
API Key: foooo
post: trace=f4a38806-8166-49a2-8770-606687723a8d,id=f4a38806-8166-49a2-8770-606687723a8d; trace=fe2dc59c-e65d-4e95-9a73-c909aa520462,id=fe2dc59c-e65d-4e95-9a73-c909aa520462; trace=d2f29ad4-b250-4b63-9744-e338c5d26993,id=d2f29ad4-b250-4b63-9744-e338c5d26993; trace=2da6271d-b7ba-44e3-9a01-5f64e52332f8,id=2da6271d-b7ba-44e3-9a01-5f64e52332f8</pre>

python313Packages.langchain-community
<pre>FAILED tests/unit_tests/test_cache.py::test_llm_caching_async[get_sqlite_cache] - AssertionError: assert '' == 'Cached test response'

  - Cached test response
== 2 failed, 1071 passed, 685 skipped, 1 deselected, 1114 warnings in 11.68s ===
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError('HTTPSConnectionPool(host=\'api.smith.langchain.com\', port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7ffeeb720050>: Failed to resolve \'api.smith.langchain.com\' ([Errno -3] Temporary failure in name resolution)"))'))
Content-Length: 181820
API Key: foooo
post: trace=21e48530-5890-408b-969b-4c144e8d8c10,id=21e48530-5890-408b-969b-4c144e8d8c10; trace=21e48530-5890-408b-969b-4c144e8d8c10,id=e712dec0-625c-41fb-9331-085c77139086; trace=21e48530-5890-408b-969b-4c144e8d8c10,id=f85dfd3f-8caa-4c35-b15b-441f25bee5c4; trace=21e48530-5890-408b-969b-4c144e8d8c10,id=a7a15265-f336-433c-93d4-31bf6436fd20; trace=21e48530-5890-408b-969b-4c144e8d8c10,id=1c2c175d-1f0a-4a99-8413-5e7d7f1ebb62; trace=7472ff4f-b6b7-4f54-8add-d38121b1557e,id=7472ff4f-b6b7-4f54-8add-d38121b1557e; trace=7472ff4f-b6b7-4f54-8add-d38121b1557e,id=eeab6147-9413-4793-b9fb-69a1ffee34a8; trace=7472ff4f-b6b7-4f54-8add-d38121b1557e,id=7845b0ca-3dfc-4a95-b280-625d47b84fd1; trace=7472ff4f-b6b7-4f54-8add-d38121b1557e,id=3d671a69-86af-48f3-947a-c62bb354db68; trace=7472ff4f-b6b7-4f54-8add-d38121b1557e,id=0ff8428e-1076-47c9-a3c8-f27dc3bc9f5d; trace=c0959a4e-4a1b-4256-a65b-9a0a85bac067,id=c0959a4e-4a1b-4256-a65b-9a0a85bac067; trace=c0959a4e-4a1b-4256-a65b-9a0a85bac067,id=18fad5ac-5ad3-46c1-8e26-5849eb30fcb9; trace=c0959a4e-4a1b-4256-a65b-9a0a85bac067,id=1858995c-ca23-46b4-83c8-664477f9ad83; trace=f9542128-ac43-4f2d-822b-256729b4b265,id=f9542128-ac43-4f2d-822b-256729b4b265; trace=f9542128-ac43-4f2d-822b-256729b4b265,id=15458068-6f5e-469a-a213-57c04fd8ad5a; trace=f9542128-ac43-4f2d-822b-256729b4b265,id=99f8bd3d-6a4f-4616-ade3-3185be10f3bc; trace=d7832cf8-21c0-4d84-b95d-19e775fb9423,id=d7832cf8-21c0-4d84-b95d-19e775fb9423; trace=d7832cf8-21c0-4d84-b95d-19e775fb9423,id=335e9ef6-7403-457e-90c5-d8f55ed85b7e; trace=c952ef4e-c7d0-4e58-9c4c-8ae9890d4d74,id=c952ef4e-c7d0-4e58-9c4c-8ae9890d4d74; trace=c952ef4e-c7d0-4e58-9c4c-8ae9890d4d74,id=24c7d1c4-6869-41fd-969c-6211e9b9b44d; trace=c952ef4e-c7d0-4e58-9c4c-8ae9890d4d74,id=03f390b5-1066-4772-8bc2-6e92aaf5cc99; trace=d7eb6e1c-6f70-4dfe-9084-5054b56020f2,id=d7eb6e1c-6f70-4dfe-9084-5054b56020f2; trace=d7eb6e1c-6f70-4dfe-9084-5054b56020f2,id=ae3ecd26-cc06-4c95-882d-21e107533f40; trace=d785daea-d04a-4edf-99ed-87f1444d57ff,id=d785daea-d04a-4edf-99ed-87f1444d57ff; trace=d2750dee-bbd5-4564-8604-4878583f8886,id=d2750dee-bbd5-4564-8604-4878583f8886; trace=d2750dee-bbd5-4564-8604-4878583f8886,id=318593d0-1f03-4601-a3db-ffebeb2c9812; trace=08d7f193-7d3a-476d-90c1-926ae7f6cc6f,id=08d7f193-7d3a-476d-90c1-926ae7f6cc6f; trace=08d7f193-7d3a-476d-90c1-926ae7f6cc6f,id=74f80b3b-1264-42f3-90d6-18f8a35fa116; trace=5a543e42-95ea-4309-b60d-991ca87d39d8,id=5a543e42-95ea-4309-b60d-991ca87d39d8; trace=5a543e42-95ea-4309-b60d-991ca87d39d8,id=5c0c71e0-9199-4c2e-8de7-9ab68170e5ed; trace=4c8668c6-71c0-4009-9273-517431abd0bb,id=4c8668c6-71c0-4009-9273-517431abd0bb; trace=4c8668c6-71c0-4009-9273-517431abd0bb,id=5c37af0b-bad4-49f8-807e-208268383386; trace=b7640201-0e21-455c-a3fb-73cb42045ac3,id=b7640201-0e21-455c-a3fb-73cb42045ac3; trace=b7640201-0e21-455c-a3fb-73cb42045ac3,id=7eb549bf-3a71-4c05-a0dd-a0a896ad189e; trace=b7640201-0e21-455c-a3fb-73cb42045ac3,id=c9975086-b477-4423-8292-35f6ec7e407c; trace=b7640201-0e21-455c-a3fb-73cb42045ac3,id=39ef6d58-b207-42cc-b114-0801f564bd09; trace=b7640201-0e21-455c-a3fb-73cb42045ac3,id=dc2da51c-e7c8-4ae0-875a-211866587444; trace=533039a0-6c90-443a-9683-dad1f2724e97,id=533039a0-6c90-443a-9683-dad1f2724e97; trace=533039a0-6c90-443a-9683-dad1f2724e97,id=125a9c11-8b49-4839-bc95-fef21b1a6bc4; trace=533039a0-6c90-443a-9683-dad1f2724e97,id=967e9884-f928-458d-94d8-67678cd11286; trace=533039a0-6c90-443a-9683-dad1f2724e97,id=ddd1e72b-d418-4f09-a44b-9f3993f8be7d; trace=533039a0-6c90-443a-9683-dad1f2724e97,id=3f027a8f-e80d-4d6b-9ffe-c4d6a58769de; trace=90f526ed-5870-4c18-b290-3c724f1c18fa,id=90f526ed-5870-4c18-b290-3c724f1c18fa; trace=90f526ed-5870-4c18-b290-3c724f1c18fa,id=2926a2d1-f530-4205-bc04-e1307ca2e6a6; trace=90f526ed-5870-4c18-b290-3c724f1c18fa,id=ca26ff18-d698-4c4b-bf84-580e5c131bea; trace=90f526ed-5870-4c18-b290-3c724f1c18fa,id=aed27c9a-ef27-4848-8808-5982247236cc; trace=90f526ed-5870-4c18-b290-3c724f1c18fa,id=a20be46a-26fa-49c1-84d9-19b30e17812a
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError('HTTPSConnectionPool(host=\'api.smith.langchain.com\', port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7ffeeb722490>: Failed to resolve \'api.smith.langchain.com\' ([Errno -3] Temporary failure in name resolution)"))'))
Content-Length: 93849
API Key: foooo
post: trace=5ad3769f-54b5-4c27-a293-06fb9f77c148,id=5ad3769f-54b5-4c27-a293-06fb9f77c148; trace=727545ec-6992-477f-8318-246934c5bde2,id=727545ec-6992-477f-8318-246934c5bde2; trace=54470631-6d28-48bb-9697-133ab74085d7,id=54470631-6d28-48bb-9697-133ab74085d7; trace=a243f810-c9d7-42cf-99d5-9b0162926a53,id=a243f810-c9d7-42cf-99d5-9b0162926a53; trace=b11f9147-1e77-47d4-a2bc-88b37de8519a,id=b11f9147-1e77-47d4-a2bc-88b37de8519a; trace=b12368ba-8b2f-429a-a0d0-19ca5102d21e,id=b12368ba-8b2f-429a-a0d0-19ca5102d21e; trace=86cd8284-3341-4633-9a23-c2ada23943d0,id=86cd8284-3341-4633-9a23-c2ada23943d0; trace=6427587f-3766-4078-9f8b-88b68ea85974,id=6427587f-3766-4078-9f8b-88b68ea85974; trace=7dfc6a5d-7098-4736-ad31-e8131ac1e75c,id=7dfc6a5d-7098-4736-ad31-e8131ac1e75c; trace=dee38905-51bb-4c44-afd2-ff87a8ead888,id=dee38905-51bb-4c44-afd2-ff87a8ead888; trace=9a3ba6a6-ec35-43ed-b008-c175f2da622c,id=9a3ba6a6-ec35-43ed-b008-c175f2da622c; trace=17e99c23-5bec-48f8-a14a-9f69646c7326,id=17e99c23-5bec-48f8-a14a-9f69646c7326; trace=b0397981-42fa-4a07-8464-92ca1e4ef39b,id=b0397981-42fa-4a07-8464-92ca1e4ef39b; trace=da0f797b-4d59-4864-907e-4d4fdc08fc70,id=da0f797b-4d59-4864-907e-4d4fdc08fc70; trace=41fdf73e-62e2-4982-b3dd-337a893a7448,id=41fdf73e-62e2-4982-b3dd-337a893a7448; trace=b1212c1b-e829-40c0-9875-2fcebe43d9ed,id=b1212c1b-e829-40c0-9875-2fcebe43d9ed; trace=c4d89cdc-c794-4902-b59b-cbd5b3db03d4,id=c4d89cdc-c794-4902-b59b-cbd5b3db03d4; trace=cd3277af-ec5e-452a-9720-af46b1d7b561,id=cd3277af-ec5e-452a-9720-af46b1d7b561; trace=49c8aa39-22be-42f2-8fb8-277c91aad568,id=49c8aa39-22be-42f2-8fb8-277c91aad568; trace=8aaa6483-7546-4df3-ab03-82d674b1c2ac,id=8aaa6483-7546-4df3-ab03-82d674b1c2ac; trace=6b294b9d-ee55-4e87-88dd-1381002c3c32,id=6b294b9d-ee55-4e87-88dd-1381002c3c32; trace=3f565395-47b5-478d-b3d4-f217440b88d8,id=3f565395-47b5-478d-b3d4-f217440b88d8; trace=75c8cb26-b44b-4aca-bce2-a666b469a5c2,id=75c8cb26-b44b-4aca-bce2-a666b469a5c2; trace=96517aec-63ff-46cf-aca6-e0862e155d0f,id=96517aec-63ff-46cf-aca6-e0862e155d0f; trace=4efc19db-db15-4be5-b93e-175b592fc2da,id=4efc19db-db15-4be5-b93e-175b592fc2da; trace=c7171e3c-7094-4424-8c3a-d4c3ebe6b3e1,id=c7171e3c-7094-4424-8c3a-d4c3ebe6b3e1; trace=97096dab-25e9-46ad-83d7-94ee13430ae2,id=97096dab-25e9-46ad-83d7-94ee13430ae2; trace=8fb2d3c2-cdc1-4e00-beeb-c008fdf753d0,id=8fb2d3c2-cdc1-4e00-beeb-c008fdf753d0; trace=93777422-4906-4be6-9889-68093ba51fde,id=93777422-4906-4be6-9889-68093ba51fde; trace=8e6f2522-3ae2-4245-8dba-dfcec4331fb0,id=8e6f2522-3ae2-4245-8dba-dfcec4331fb0; trace=af72a8c9-f1dc-40cd-a32e-2811adacddef,id=af72a8c9-f1dc-40cd-a32e-2811adacddef; trace=782db6aa-2b5b-4d95-a9c3-e481ff5c8a89,id=782db6aa-2b5b-4d95-a9c3-e481ff5c8a89; trace=8cff4af8-9e20-48b1-aa14-5f0203fea99f,id=8cff4af8-9e20-48b1-aa14-5f0203fea99f; trace=7e23f08c-f673-4021-9fd6-42e1595ccc6d,id=7e23f08c-f673-4021-9fd6-42e1595ccc6d; trace=768f58f9-2bfe-4217-acd9-ef0468925aab,id=768f58f9-2bfe-4217-acd9-ef0468925aab; trace=badf7edc-42a1-4466-9eba-718f45ef89bd,id=badf7edc-42a1-4466-9eba-718f45ef89bd; trace=e247dc73-a66d-4523-9d01-3d33491fb6de,id=e247dc73-a66d-4523-9d01-3d33491fb6de; trace=36388648-b069-4d51-8854-c52c0bd84fdd,id=36388648-b069-4d51-8854-c52c0bd84fdd; trace=a3615478-4228-4cd0-86e6-4ebf7deeb56c,id=a3615478-4228-4cd0-86e6-4ebf7deeb56c; trace=e2c5f41e-4c25-43da-a034-f221ef3a70b9,id=e2c5f41e-4c25-43da-a034-f221ef3a70b9; trace=5b329995-c0cc-48e3-afd4-44a48b36b96b,id=5b329995-c0cc-48e3-afd4-44a48b36b96b; trace=4777fbd5-095a-4ae0-8fd1-afe4e5a3213a,id=4777fbd5-095a-4ae0-8fd1-afe4e5a3213a; trace=8013f44b-a232-4c47-ab40-be2035a9bb13,id=8013f44b-a232-4c47-ab40-be2035a9bb13; trace=5d8cf33b-1c38-4e4b-b9c2-e53de38ef6ac,id=5d8cf33b-1c38-4e4b-b9c2-e53de38ef6ac; trace=f06d8f90-87dd-467f-b63b-8e876c8df26b,id=f06d8f90-87dd-467f-b63b-8e876c8df26b; trace=20a19c72-36e4-4fdc-84e7-ed8a3a61941e,id=20a19c72-36e4-4fdc-84e7-ed8a3a61941e; trace=ade98321-db1e-488b-92f2-06bb4f1e16a7,id=ade98321-db1e-488b-92f2-06bb4f1e16a7; trace=87d6989c-f750-4d15-bb3e-14b83092dbc4,id=87d6989c-f750-4d15-bb3e-14b83092dbc4; trace=8b2b839f-11cf-48c3-b074-e6e599c24ee8,id=8b2b839f-11cf-48c3-b074-e6e599c24ee8; trace=224ec3a2-6d20-4ae1-ba5d-29bbd1a0a9c8,id=224ec3a2-6d20-4ae1-ba5d-29bbd1a0a9c8
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError('HTTPSConnectionPool(host=\'api.smith.langchain.com\', port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7ffeeb7a8690>: Failed to resolve \'api.smith.langchain.com\' ([Errno -3] Temporary failure in name resolution)"))'))
Content-Length: 53246
API Key: foooo
post: trace=ac944f98-b285-40a1-8bd0-5fbdb6f20f41,id=ac944f98-b285-40a1-8bd0-5fbdb6f20f41; trace=d8338ee9-b5af-43a0-a178-7f26757a2cce,id=d8338ee9-b5af-43a0-a178-7f26757a2cce; trace=f774a583-f2ab-484b-a780-08d38c017d8c,id=f774a583-f2ab-484b-a780-08d38c017d8c; trace=469931f0-edc0-4f36-a128-813e2ce994e7,id=469931f0-edc0-4f36-a128-813e2ce994e7; trace=d340653b-be22-465b-900f-bb16871edf9b,id=d340653b-be22-465b-900f-bb16871edf9b; trace=e4d9ddd4-fb5f-4958-9c1b-03211647f498,id=e4d9ddd4-fb5f-4958-9c1b-03211647f498; trace=7b5f938b-246a-41f4-acc5-9088a5343b39,id=7b5f938b-246a-41f4-acc5-9088a5343b39; trace=ad43ff53-c991-48c5-b145-86c7a2b629f9,id=ad43ff53-c991-48c5-b145-86c7a2b629f9; trace=a1d5f2cd-0935-4d69-8618-00fc30472385,id=a1d5f2cd-0935-4d69-8618-00fc30472385; trace=e37d58b6-fe65-4385-bbc3-1042687ebc60,id=e37d58b6-fe65-4385-bbc3-1042687ebc60; trace=2fa4663b-151d-450d-9267-37aef2ecf052,id=2fa4663b-151d-450d-9267-37aef2ecf052; trace=586232cf-eba1-4adc-a369-828969b6b534,id=586232cf-eba1-4adc-a369-828969b6b534; trace=d71bc41f-efe5-4090-b619-34f4adfca184,id=d71bc41f-efe5-4090-b619-34f4adfca184; trace=60a1b2c8-971a-400d-af01-9745181b847a,id=60a1b2c8-971a-400d-af01-9745181b847a; trace=50bd39fc-f39e-4da5-bb64-c9f58c662a0b,id=50bd39fc-f39e-4da5-bb64-c9f58c662a0b; trace=63f4939e-d681-4762-8c54-07e36124912a,id=63f4939e-d681-4762-8c54-07e36124912a; trace=fd5ce928-7d7c-4a96-bf9e-7d4117561e6a,id=fd5ce928-7d7c-4a96-bf9e-7d4117561e6a; trace=7db9ed29-311e-45ca-8bd4-2e764032f0b1,id=7db9ed29-311e-45ca-8bd4-2e764032f0b1; trace=bceaf775-a9df-4c49-8ca3-cc06cef84c6c,id=bceaf775-a9df-4c49-8ca3-cc06cef84c6c; trace=2c45d19a-d8a6-4c99-b50e-8f7669d78379,id=2c45d19a-d8a6-4c99-b50e-8f7669d78379; trace=e3f0e928-87ac-468d-a2e3-ef6ce9d5d474,id=e3f0e928-87ac-468d-a2e3-ef6ce9d5d474; trace=217f9e2f-ea86-4718-ae9d-e3ccac7ed3ce,id=217f9e2f-ea86-4718-ae9d-e3ccac7ed3ce; trace=01e0bcf6-bd9a-4762-84ea-c80910fef270,id=01e0bcf6-bd9a-4762-84ea-c80910fef270; trace=961301be-e743-4c60-ae71-1864718c9ec7,id=961301be-e743-4c60-ae71-1864718c9ec7; trace=d2597d52-51bd-4393-9fe9-bf6040951e13,id=d2597d52-51bd-4393-9fe9-bf6040951e13; trace=682af645-f009-4a36-b851-8d50119f3325,id=682af645-f009-4a36-b851-8d50119f3325; trace=0ee49037-4fe6-4fb2-9c24-0cdd2bbd4685,id=0ee49037-4fe6-4fb2-9c24-0cdd2bbd4685; trace=f513cfa1-1dc1-48e5-aad8-90b68b3840ad,id=f513cfa1-1dc1-48e5-aad8-90b68b3840ad; trace=86fdbc4e-c506-414a-8ad0-9048dee01166,id=86fdbc4e-c506-414a-8ad0-9048dee01166; trace=576a9724-3d39-4313-bbca-549052d23719,id=576a9724-3d39-4313-bbca-549052d23719; trace=633cf30b-a7db-47b3-b006-76260834f511,id=633cf30b-a7db-47b3-b006-76260834f511; trace=6a6c7297-28cf-46c9-989c-1e70c9a8324d,id=6a6c7297-28cf-46c9-989c-1e70c9a8324d; trace=ff2d7f52-c400-419b-9913-d3bc3b7f1124,id=ff2d7f52-c400-419b-9913-d3bc3b7f1124; trace=4260cbde-fa51-4da2-8b93-ada397f04971,id=4260cbde-fa51-4da2-8b93-ada397f04971; trace=677f80f8-6b79-4daf-8406-333375caebc4,id=677f80f8-6b79-4daf-8406-333375caebc4; trace=c3619e2a-8360-4e08-9661-8a212ff62d62,id=c3619e2a-8360-4e08-9661-8a212ff62d62; trace=df804e6b-7727-4055-b4e0-ef54058fc8b0,id=df804e6b-7727-4055-b4e0-ef54058fc8b0; trace=ba75a93f-3ef7-414f-8d2f-2edd17aa2b78,id=ba75a93f-3ef7-414f-8d2f-2edd17aa2b78; trace=e3cf5171-f665-446b-ad9a-cdcd52866abd,id=e3cf5171-f665-446b-ad9a-cdcd52866abd; trace=c3bb09de-a44a-4762-9972-9e3754a0a9dd,id=c3bb09de-a44a-4762-9972-9e3754a0a9dd; trace=de6b08e5-e6b8-4e0a-9878-afac0d6a6cff,id=de6b08e5-e6b8-4e0a-9878-afac0d6a6cff; trace=7823fcc1-b3e6-43e9-8a8b-0e0031332659,id=7823fcc1-b3e6-43e9-8a8b-0e0031332659; trace=f0de965a-514e-4f9b-ae27-095db3c63264,id=f0de965a-514e-4f9b-ae27-095db3c63264; trace=dd223456-408a-4609-8a3b-d8c3b2301d0a,id=dd223456-408a-4609-8a3b-d8c3b2301d0a; trace=4caade0a-2cde-4579-9e10-c4da49ecf9c9,id=4caade0a-2cde-4579-9e10-c4da49ecf9c9; trace=eac24707-9de8-4eb3-a1af-1b30d8439b64,id=eac24707-9de8-4eb3-a1af-1b30d8439b64; trace=093f9e63-8164-4241-9624-547d799afec2,id=093f9e63-8164-4241-9624-547d799afec2; trace=7cb62c51-c1b5-47a9-ae20-61c2b5356454,id=7cb62c51-c1b5-47a9-ae20-61c2b5356454; trace=732ec70d-751a-472a-988e-622878211eb8,id=732ec70d-751a-472a-988e-622878211eb8; trace=04134de3-3f9c-459e-90e2-cbae22e7456c,id=04134de3-3f9c-459e-90e2-cbae22e7456c
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError('HTTPSConnectionPool(host=\'api.smith.langchain.com\', port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7ffeeb7aa850>: Failed to resolve \'api.smith.langchain.com\' ([Errno -3] Temporary failure in name resolution)"))'))
Content-Length: 5914
API Key: foooo
post: trace=46171d70-1558-444c-ba08-0a288660641d,id=46171d70-1558-444c-ba08-0a288660641d; trace=13d45a2d-910c-42df-a4d9-700b2cb5cad2,id=13d45a2d-910c-42df-a4d9-700b2cb5cad2; trace=01320411-c188-4444-bcdd-9d7a142ab9fb,id=01320411-c188-4444-bcdd-9d7a142ab9fb; trace=417b679f-ef01-417d-9d2c-f94a3891badc,id=417b679f-ef01-417d-9d2c-f94a3891badc</pre>

---
WARNING: Some logs were not included in this report: there were too many.
