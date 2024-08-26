From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ngx: adopt, 2.11.4 -> 2.11.6
Date: Mon, 26 Aug 2024 09:45:47 +0000
Message-ID: <336797.c2309799305@nixpkgs.nixlore.dev>
In-Reply-To: <336797@nixpkgs.nixlore.dev>
References: <336797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336797#issuecomment-2309799305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 336797` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- khoj
- khoj.dist
- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.tensorflow-datasets
- python311Packages.tensorflow-datasets.dist

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  8 packages failed to build:

- python311Packages.llama-index
- python311Packages.llama-index-readers-file
- python311Packages.llama-index-readers-file.dist
- python311Packages.llama-index-readers-s3
- python311Packages.llama-index-readers-s3.dist
- python311Packages.llama-index.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist

  128 packages built:

- aider-chat
- aider-chat.dist
- datatrove
- datatrove.dist
- disko
- open-interpreter (python312Packages.open-interpreter)
- open-interpreter.dist (python312Packages.open-interpreter.dist)
- open-webui
- open-webui.dist
- paperless-ngx
- python311Packages.dataprep-ml
- python311Packages.dataprep-ml.dist
- python311Packages.g2pkk
- python311Packages.g2pkk.dist
- python311Packages.graphrag
- python311Packages.graphrag.dist
- python311Packages.hakuin
- python311Packages.hakuin.dist
- python311Packages.langchain-huggingface
- python311Packages.langchain-huggingface.dist
- python311Packages.llama-index-agent-openai
- python311Packages.llama-index-agent-openai.dist
- python311Packages.llama-index-cli
- python311Packages.llama-index-cli.dist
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
- python311Packages.llama-index-readers-json
- python311Packages.llama-index-readers-json.dist
- python311Packages.llama-index-readers-llama-parse
- python311Packages.llama-index-readers-llama-parse.dist
- python311Packages.llama-index-readers-twitter
- python311Packages.llama-index-readers-twitter.dist
- python311Packages.llama-index-readers-txtai
- python311Packages.llama-index-readers-txtai.dist
- python311Packages.llama-index-readers-weather
- python311Packages.llama-index-readers-weather.dist
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.llama-index-vector-stores-chroma.dist
- python311Packages.llama-index-vector-stores-google
- python311Packages.llama-index-vector-stores-google.dist
- python311Packages.llama-index-vector-stores-postgres
- python311Packages.llama-index-vector-stores-postgres.dist
- python311Packages.llama-index-vector-stores-qdrant
- python311Packages.llama-index-vector-stores-qdrant.dist
- python311Packages.llama-parse
- python311Packages.llama-parse.dist
- python311Packages.manifest-ml
- python311Packages.manifest-ml.dist
- python311Packages.mindsdb-evaluator
- python311Packages.mindsdb-evaluator.dist
- python311Packages.niaarm
- python311Packages.niaarm.dist
- python311Packages.nltk
- python311Packages.nltk.dist
- python311Packages.open-interpreter
- python311Packages.open-interpreter.dist
- python311Packages.rouge-score
- python311Packages.rouge-score.dist
- python311Packages.sentence-transformers
- python311Packages.sentence-transformers.dist
- python311Packages.ttstokenizer
- python311Packages.ttstokenizer.dist
- python311Packages.type-infer
- python311Packages.type-infer.dist
- python311Packages.unstructured
- python311Packages.unstructured.dist
- python312Packages.dataprep-ml
- python312Packages.dataprep-ml.dist
- python312Packages.g2pkk
- python312Packages.g2pkk.dist
- python312Packages.graphrag
- python312Packages.graphrag.dist
- python312Packages.hakuin
- python312Packages.hakuin.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.mindsdb-evaluator
- python312Packages.mindsdb-evaluator.dist
- python312Packages.niaarm
- python312Packages.niaarm.dist
- python312Packages.nltk
- python312Packages.nltk.dist
- python312Packages.rouge-score
- python312Packages.rouge-score.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.ttstokenizer
- python312Packages.ttstokenizer.dist
- python312Packages.type-infer
- python312Packages.type-infer.dist
- python312Packages.unstructured
- python312Packages.unstructured.dist
