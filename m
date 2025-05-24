From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.nltk: add data(Dir) passthru, run tests
Date: Sat, 24 May 2025 18:15:27 +0000
Message-ID: <409680.c2906961310@nixpkgs.nixlore.dev>
In-Reply-To: <409680@nixpkgs.nixlore.dev>
References: <409680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409680#issuecomment-2906961310
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 409680`

---
### `aarch64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :white_check_mark: 133 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- datatrove
- datatrove.dist
- mealie
- mealie.dist
- open-interpreter (python312Packages.open-interpreter)
- open-interpreter.dist (python312Packages.open-interpreter.dist)
- paperless-ngx
- paperless-ngx.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- python312Packages.dataprep-ml
- python312Packages.dataprep-ml.dist
- python312Packages.g2pkk
- python312Packages.g2pkk.dist
- python312Packages.hakuin
- python312Packages.hakuin.dist
- python312Packages.ingredient-parser-nlp
- python312Packages.ingredient-parser-nlp.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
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
- python312Packages.lm-eval
- python312Packages.lm-eval.dist
- python312Packages.mindsdb-evaluator
- python312Packages.mindsdb-evaluator.dist
- python312Packages.niaarm
- python312Packages.niaarm.dist
- python312Packages.nltk
- python312Packages.nltk.dist
- python312Packages.rouge-score
- python312Packages.rouge-score.dist
- safety-cli (python312Packages.safety)
- safety-cli.dist (python312Packages.safety.dist)
- python312Packages.textblob
- python312Packages.textblob.dist
- python312Packages.ttstokenizer
- python312Packages.ttstokenizer.dist
- python312Packages.type-infer
- python312Packages.type-infer.dist
- python312Packages.unstructured
- python312Packages.unstructured.dist
- whisperx (python312Packages.whisperx)
- whisperx.dist (python312Packages.whisperx.dist)
- python313Packages.g2pkk
- python313Packages.g2pkk.dist
- python313Packages.hakuin
- python313Packages.hakuin.dist
- python313Packages.ingredient-parser-nlp
- python313Packages.ingredient-parser-nlp.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.nltk
- python313Packages.nltk.dist
- python313Packages.open-interpreter
- python313Packages.open-interpreter.dist
- python313Packages.rouge-score
- python313Packages.rouge-score.dist
- python313Packages.safety
- python313Packages.safety.dist
- python313Packages.textblob
- python313Packages.textblob.dist
- python313Packages.ttstokenizer
- python313Packages.ttstokenizer.dist
- python313Packages.unstructured
- python313Packages.unstructured.dist
- python313Packages.whisperx
- python313Packages.whisperx.dist
- streamcontroller
- tts
- tts.dist

---
### `aarch64-darwin`

  :fast_forward: 10 packages marked as broken and skipped:

- open-webui
- open-webui.dist
- paperless-ngx
- paperless-ngx.dist
- private-gpt
- private-gpt.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :white_check_mark: 131 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- datatrove
- datatrove.dist
- mealie
- mealie.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- python312Packages.dataprep-ml
- python312Packages.dataprep-ml.dist
- python312Packages.g2pkk
- python312Packages.g2pkk.dist
- python312Packages.hakuin
- python312Packages.hakuin.dist
- python312Packages.ingredient-parser-nlp
- python312Packages.ingredient-parser-nlp.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
- python312Packages.llama-index
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-agent-openai.dist
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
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
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.lm-eval
- python312Packages.lm-eval.dist
- python312Packages.mindsdb-evaluator
- python312Packages.mindsdb-evaluator.dist
- python312Packages.niaarm
- python312Packages.niaarm.dist
- python312Packages.nltk
- python312Packages.nltk.dist
- python312Packages.rouge-score
- python312Packages.rouge-score.dist
- safety-cli (python312Packages.safety)
- safety-cli.dist (python312Packages.safety.dist)
- python312Packages.textblob
- python312Packages.textblob.dist
- python312Packages.ttstokenizer
- python312Packages.ttstokenizer.dist
- python312Packages.type-infer
- python312Packages.type-infer.dist
- python312Packages.unstructured
- python312Packages.unstructured.dist
- whisperx (python312Packages.whisperx)
- whisperx.dist (python312Packages.whisperx.dist)
- python313Packages.g2pkk
- python313Packages.g2pkk.dist
- python313Packages.hakuin
- python313Packages.hakuin.dist
- python313Packages.ingredient-parser-nlp
- python313Packages.ingredient-parser-nlp.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.nltk
- python313Packages.nltk.dist
- python313Packages.rouge-score
- python313Packages.rouge-score.dist
- python313Packages.safety
- python313Packages.safety.dist
- python313Packages.textblob
- python313Packages.textblob.dist
- python313Packages.ttstokenizer
- python313Packages.ttstokenizer.dist
- python313Packages.unstructured
- python313Packages.unstructured.dist
- python313Packages.whisperx
- python313Packages.whisperx.dist
- tts
- tts.dist
- unstructured-api
