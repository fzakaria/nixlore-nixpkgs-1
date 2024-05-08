From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.openai: 1.23.6 -> 1.27.0
Date: Wed, 08 May 2024 22:07:53 +0000
Message-ID: <308638.c2101583501@nixpkgs.nixlore.dev>
In-Reply-To: <308638@nixpkgs.nixlore.dev>
References: <308638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308638#issuecomment-2101583501
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 308638` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist

  12 packages failed to build:

- python311Packages.llama-index
- python311Packages.llama-index-cli
- python311Packages.llama-index-cli.dist
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.llama-index-vector-stores-chroma.dist
- python311Packages.llama-index.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist

  178 packages built:

- chatblade
- chatblade.dist
- checkov
- checkov.dist
- home-assistant-component-tests.openai_conversation
- imaginer
- llm (python311Packages.llm)
- llm.dist (python311Packages.llm.dist)
- open-interpreter (python311Packages.open-interpreter)
- open-interpreter.dist (python311Packages.open-interpreter.dist)
- openai (python311Packages.openai)
- openai.dist (python311Packages.openai.dist)
- pentestgpt
- pentestgpt.dist
- python311Packages.clarifai
- python311Packages.clarifai.dist
- python311Packages.guidance
- python311Packages.guidance.dist
- python311Packages.instructor
- python311Packages.instructor.dist
- python311Packages.langchain
- python311Packages.langchain-community
- python311Packages.langchain-community.dist
- python311Packages.langchain-core
- python311Packages.langchain-core.dist
- python311Packages.langchain-text-splitters
- python311Packages.langchain-text-splitters.dist
- python311Packages.langchain.dist
- python311Packages.langsmith
- python311Packages.langsmith.dist
- python311Packages.litellm
- python311Packages.litellm.dist
- python311Packages.llama-index-agent-openai
- python311Packages.llama-index-agent-openai.dist
- python311Packages.llama-index-core
- python311Packages.llama-index-core.dist
- python311Packages.llama-index-embeddings-gemini
- python311Packages.llama-index-embeddings-gemini.dist
- python311Packages.llama-index-embeddings-google
- python311Packages.llama-index-embeddings-google.dist
- python311Packages.llama-index-embeddings-huggingface
- python311Packages.llama-index-embeddings-huggingface.dist
- python311Packages.llama-index-embeddings-ollama
- python311Packages.llama-index-embeddings-ollama.dist
- python311Packages.llama-index-embeddings-openai
- python311Packages.llama-index-embeddings-openai.dist
- python311Packages.llama-index-graph-stores-nebula
- python311Packages.llama-index-graph-stores-nebula.dist
- python311Packages.llama-index-graph-stores-neo4j
- python311Packages.llama-index-graph-stores-neo4j.dist
- python311Packages.llama-index-graph-stores-neptune
- python311Packages.llama-index-graph-stores-neptune.dist
- python311Packages.llama-index-indices-managed-llama-cloud
- python311Packages.llama-index-indices-managed-llama-cloud.dist
- python311Packages.llama-index-legacy
- python311Packages.llama-index-legacy.dist
- python311Packages.llama-index-llms-ollama
- python311Packages.llama-index-llms-ollama.dist
- python311Packages.llama-index-llms-openai
- python311Packages.llama-index-llms-openai-like
- python311Packages.llama-index-llms-openai-like.dist
- python311Packages.llama-index-llms-openai.dist
- python311Packages.llama-index-multi-modal-llms-openai
- python311Packages.llama-index-multi-modal-llms-openai.dist
- python311Packages.llama-index-program-openai
- python311Packages.llama-index-program-openai.dist
- python311Packages.llama-index-question-gen-openai
- python311Packages.llama-index-question-gen-openai.dist
- python311Packages.llama-index-readers-database
- python311Packages.llama-index-readers-database.dist
- python311Packages.llama-index-readers-file
- python311Packages.llama-index-readers-file.dist
- python311Packages.llama-index-readers-json
- python311Packages.llama-index-readers-json.dist
- python311Packages.llama-index-readers-llama-parse
- python311Packages.llama-index-readers-llama-parse.dist
- python311Packages.llama-index-readers-s3
- python311Packages.llama-index-readers-s3.dist
- python311Packages.llama-index-readers-twitter
- python311Packages.llama-index-readers-twitter.dist
- python311Packages.llama-index-readers-txtai
- python311Packages.llama-index-readers-txtai.dist
- python311Packages.llama-index-readers-weather
- python311Packages.llama-index-readers-weather.dist
- python311Packages.llama-index-vector-stores-google
- python311Packages.llama-index-vector-stores-google.dist
- python311Packages.llama-index-vector-stores-postgres
- python311Packages.llama-index-vector-stores-postgres.dist
- python311Packages.llama-index-vector-stores-qdrant
- python311Packages.llama-index-vector-stores-qdrant.dist
- python311Packages.llama-parse
- python311Packages.llama-parse.dist
- python312Packages.clarifai
- python312Packages.clarifai.dist
- python312Packages.guidance
- python312Packages.guidance.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.langchain
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.litellm
- python312Packages.litellm.dist
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-agent-openai.dist
- python312Packages.llama-index-core
- python312Packages.llama-index-core.dist
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-gemini.dist
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-google.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-ollama.dist
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-embeddings-openai.dist
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-nebula.dist
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-graph-stores-neptune.dist
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-indices-managed-llama-cloud.dist
- python312Packages.llama-index-legacy
- python312Packages.llama-index-legacy.dist
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-ollama.dist
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llama-index-llms-openai.dist
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-multi-modal-llms-openai.dist
- python312Packages.llama-index-program-openai
- python312Packages.llama-index-program-openai.dist
- python312Packages.llama-index-question-gen-openai
- python312Packages.llama-index-question-gen-openai.dist
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-database.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-json.dist
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-llama-parse.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-twitter.dist
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-txtai.dist
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-readers-weather.dist
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.open-interpreter
- python312Packages.open-interpreter.dist
- python312Packages.openai
- python312Packages.openai.dist
- shell-genie
- shell-genie.dist
- shell-gpt
- shell-gpt.dist
