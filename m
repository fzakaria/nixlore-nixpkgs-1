From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.jiter: 0.5.0 -> 0.6.1
Date: Tue, 29 Oct 2024 11:32:04 +0000
Message-ID: <352075.c2443960878@nixpkgs.nixlore.dev>
In-Reply-To: <352075@nixpkgs.nixlore.dev>
References: <352075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352075#issuecomment-2443960878
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 352075` at 467ac823 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  :fast_forward: 79 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- khoj
- mealie
- open-interpreter
- private-gpt
- python311Packages.llama-index
- python311Packages.llama-index-agent-openai
- python311Packages.llama-index-cli
- python311Packages.llama-index-core
- python311Packages.llama-index-embeddings-gemini
- python311Packages.llama-index-embeddings-google
- python311Packages.llama-index-embeddings-huggingface
- python311Packages.llama-index-embeddings-ollama
- python311Packages.llama-index-embeddings-openai
- python311Packages.llama-index-graph-stores-nebula
- python311Packages.llama-index-graph-stores-neo4j
- python311Packages.llama-index-graph-stores-neptune
- python311Packages.llama-index-indices-managed-llama-cloud
- python311Packages.llama-index-legacy
- python311Packages.llama-index-llms-ollama
- python311Packages.llama-index-llms-openai
- python311Packages.llama-index-llms-openai-like
- python311Packages.llama-index-multi-modal-llms-openai
- python311Packages.llama-index-program-openai
- python311Packages.llama-index-question-gen-openai
- python311Packages.llama-index-readers-database
- python311Packages.llama-index-readers-file
- python311Packages.llama-index-readers-json
- python311Packages.llama-index-readers-llama-parse
- python311Packages.llama-index-readers-s3
- python311Packages.llama-index-readers-twitter
- python311Packages.llama-index-readers-txtai
- python311Packages.llama-index-readers-weather
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.llama-index-vector-stores-google
- python311Packages.llama-index-vector-stores-postgres
- python311Packages.llama-index-vector-stores-qdrant
- python311Packages.llama-parse
- python311Packages.mmcv
- python311Packages.mmengine
- python311Packages.open-interpreter
- python311Packages.private-gpt
- python312Packages.llama-index
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-cli
- python312Packages.llama-index-core
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-legacy
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-program-openai
- python312Packages.llama-index-question-gen-openai
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-parse
- python312Packages.mmcv
- python312Packages.mmengine
- python312Packages.open-interpreter
- python312Packages.private-gpt

  :x: 7 packages failed to build:

- dbx
- open-webui
- openllm
- python311Packages.graphrag
- python311Packages.langchain-chroma
- python312Packages.graphrag
- python312Packages.langchain-chroma

  :white_check_mark: 68 packages built:

- aider-chat
- chatblade
- checkov
- imaginer
- llm (python312Packages.llm)
- mlflow-server
- openai (python312Packages.openai)
- pentestgpt
- python311Packages.anthropic
- python311Packages.databricks-sdk
- python311Packages.guidance
- python311Packages.instructor
- python311Packages.jiter
- python311Packages.langchain
- python311Packages.langchain-aws
- python311Packages.langchain-azure-dynamic-sessions
- python311Packages.langchain-community
- python311Packages.langchain-core
- python311Packages.langchain-huggingface
- python311Packages.langchain-mongodb
- python311Packages.langchain-ollama
- python311Packages.langchain-openai
- python311Packages.langchain-standard-tests
- python311Packages.langchain-text-splitters
- python311Packages.langgraph
- python311Packages.langgraph-checkpoint
- python311Packages.langgraph-checkpoint-postgres
- python311Packages.langgraph-checkpoint-sqlite
- python311Packages.langsmith
- python311Packages.litellm
- python311Packages.llm
- python311Packages.llmx
- python311Packages.mlflow
- python311Packages.openai
- python311Packages.sagemaker
- python311Packages.sagemaker-mlflow
- python311Packages.speechrecognition
- python312Packages.anthropic
- python312Packages.databricks-sdk
- python312Packages.guidance
- python312Packages.instructor
- python312Packages.jiter
- python312Packages.langchain
- python312Packages.langchain-aws
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-community
- python312Packages.langchain-core
- python312Packages.langchain-huggingface
- python312Packages.langchain-mongodb
- python312Packages.langchain-ollama
- python312Packages.langchain-openai
- python312Packages.langchain-standard-tests
- python312Packages.langchain-text-splitters
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langsmith
- python312Packages.litellm
- python312Packages.llmx
- python312Packages.mlflow
- python312Packages.sagemaker
- python312Packages.sagemaker-mlflow
- python312Packages.speechrecognition
- shell-genie
- shell-gpt
- sploitscan
- vimPlugins.aider-nvim
