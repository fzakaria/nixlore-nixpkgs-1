From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langsmith: 0.3.22 -> 0.3.45
Date: Sat, 14 Jun 2025 00:26:56 +0000
Message-ID: <415951.c2972029433@nixpkgs.nixlore.dev>
In-Reply-To: <415951@nixpkgs.nixlore.dev>
References: <415951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415951#issuecomment-2972029433
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415951`
Commit: `e8d9e8b0a97166431ccc24101b4f8ff4f79df7a6`

---
### `x86_64-linux`

  :x: 124 packages failed to build:

- mlflow-server
- mlflow-server.dist
- open-webui
- open-webui.dist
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
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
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
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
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

  :white_check_mark: 4 packages built:

- python312Packages.langsmith
- python312Packages.langsmith.dist
- python313Packages.langsmith
- python313Packages.langsmith.dist

---

Error logs: `x86_64-linux`

python312Packages.langchain-core
<pre> - Adding langchain_core/utils/usage.py -> langchain_core/utils/usage.py
 - Adding langchain_core/utils/utils.py -> langchain_core/utils/utils.py
 - Adding langchain_core/vectorstores/__init__.py -> langchain_core/vectorstores/__init__.py
 - Adding langchain_core/vectorstores/base.py -> langchain_core/vectorstores/base.py
 - Adding langchain_core/vectorstores/in_memory.py -> langchain_core/vectorstores/in_memory.py
 - Adding langchain_core/vectorstores/utils.py -> langchain_core/vectorstores/utils.py
 - Adding langchain_core/version.py -> langchain_core/version.py
 - Adding langchain_core-0.3.62.dist-info/RECORD -> langchain_core-0.3.62.dist-info/RECORD
Successfully built langchain_core-0.3.62-py3-none-any.whl
Finished creating a wheel...
/build/source/libs/core/dist /build/source/libs/core
Unpacking to: unpacked/langchain_core-0.3.62...OK
Repacking wheel as ./langchain_core-0.3.62-py3-none-any.whl...OK
/build/source/libs/core
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for langchain_core-0.3.62-py3-none-any.whl
  - langsmith<0.4,>=0.1.126 not satisfied by version 0.4.1</pre>
