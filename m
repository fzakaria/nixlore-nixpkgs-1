From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [staging-next] fix python modules
Date: Fri, 05 Jul 2024 16:05:38 +0000
Message-ID: <324820.c2211118170@nixpkgs.nixlore.dev>
In-Reply-To: <324820@nixpkgs.nixlore.dev>
References: <324820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324820#issuecomment-2211118170
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 324820` at c0eac172 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  46 packages marked as broken and skipped:

- khoj
- open-webui
- python311Packages.fastai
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
- python311Packages.private-gpt
- python311Packages.spacy
- python311Packages.spacy-lookups-data
- python311Packages.spacy-transformers
- python311Packages.textacy
- python311Packages.textnets
- python312Packages.duckdb-engine
- python312Packages.langchain-community
- python312Packages.pyannote-audio
- whisper-ctranslate2

  44 packages failed to build:

- pandoc-eqnos
- pandoc-fignos
- pandoc-secnos
- pandoc-tablenos
- pentestgpt
- python311Packages.ax
- python311Packages.botorch
- python311Packages.dbt-adapters
- python311Packages.dbt-bigquery
- python311Packages.dbt-common
- python311Packages.dbt-core
- python311Packages.dbt-postgres
- python311Packages.dbt-redshift
- python311Packages.dbt-snowflake
- python311Packages.gpytorch
- python311Packages.instructor
- python311Packages.langchain
- python311Packages.langchain-chroma
- python311Packages.langchain-community
- python311Packages.langchain-core
- python311Packages.langchain-text-splitters
- python311Packages.langsmith
- python311Packages.optuna
- python311Packages.pandoc-xnos
- python311Packages.pyannote-audio
- python311Packages.pyannote-pipeline
- python311Packages.thinc
- python312Packages.ax
- python312Packages.botorch
- python312Packages.dbt-bigquery
- python312Packages.dbt-redshift
- python312Packages.dbt-snowflake
- python312Packages.gpytorch
- python312Packages.instructor
- python312Packages.langchain
- python312Packages.langchain-chroma
- python312Packages.langchain-core
- python312Packages.langchain-text-splitters
- python312Packages.langsmith
- python312Packages.optuna
- python312Packages.pandoc-xnos
- python312Packages.pyannote-pipeline
- python312Packages.thinc
- shell-gpt

  9 packages built successfully:

- dbt (python312Packages.dbt-core)
- python311Packages.anthropic
- python311Packages.duckdb-engine
- python311Packages.jiter
- python312Packages.anthropic
- python312Packages.dbt-adapters
- python312Packages.dbt-common
- python312Packages.dbt-postgres
- python312Packages.jiter

--------

Result of `nixpkgs-review pr 324820` at c0eac172 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- khoj
- open-webui
- python312Packages.duckdb-engine
- python312Packages.langchain-community
- python312Packages.pyannote-audio
- whisper-ctranslate2

  2 packages failed to build:

- python311Packages.ax <https://gist.github.com/natsukium/87ad45e47542ab390fff3f0a2977d372>
- python312Packages.ax <https://gist.github.com/natsukium/13e370c4ef6463b8f8d01ae9d0e06dfb>

  93 packages built successfully:

- dbt (python312Packages.dbt-core)
- pandoc-eqnos
- pandoc-fignos
- pandoc-secnos
- pandoc-tablenos
- pentestgpt
- python311Packages.anthropic
- python311Packages.botorch
- python311Packages.clarifai
- python311Packages.dbt-adapters
- python311Packages.dbt-bigquery
- python311Packages.dbt-common
- python311Packages.dbt-core
- python311Packages.dbt-postgres
- python311Packages.dbt-redshift
- python311Packages.dbt-snowflake
- python311Packages.duckdb-engine
- python311Packages.fastai
- python311Packages.gpytorch
- python311Packages.instructor
- python311Packages.jiter
- python311Packages.langchain
- python311Packages.langchain-chroma
- python311Packages.langchain-community
- python311Packages.langchain-core
- python311Packages.langchain-text-splitters
- python311Packages.langsmith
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
- python311Packages.optuna
- python311Packages.pandoc-xnos
- python311Packages.private-gpt
- python311Packages.pyannote-audio
- python311Packages.pyannote-pipeline
- python311Packages.spacy
- python311Packages.spacy-lookups-data
- python311Packages.spacy-transformers
- python311Packages.textacy
- python311Packages.textnets
- python311Packages.thinc
- python312Packages.anthropic
- python312Packages.botorch
- python312Packages.clarifai
- python312Packages.dbt-adapters
- python312Packages.dbt-bigquery
- python312Packages.dbt-common
- python312Packages.dbt-postgres
- python312Packages.dbt-redshift
- python312Packages.dbt-snowflake
- python312Packages.gpytorch
- python312Packages.instructor
- python312Packages.jiter
- python312Packages.langchain
- python312Packages.langchain-chroma
- python312Packages.langchain-core
- python312Packages.langchain-text-splitters
- python312Packages.langsmith
- python312Packages.optuna
- python312Packages.pandoc-xnos
- python312Packages.pyannote-pipeline
- python312Packages.thinc
- shell-gpt
