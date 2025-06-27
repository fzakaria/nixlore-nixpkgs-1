From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openai: 1.91.0 -> 1.97.0
Date: Fri, 27 Jun 2025 00:42:11 +0000
Message-ID: <420345.c3010891486@nixpkgs.nixlore.dev>
In-Reply-To: <420345@nixpkgs.nixlore.dev>
References: <420345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420345#issuecomment-3010891486
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420345`
Commit: `56354387afc4d4ee15c2df3a02dc741c35a9dac7`

---
### `aarch64-darwin`

  :x: 55 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- mealie
- mealie.dist
- mlflow-server
- mlflow-server.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 441 packages built:

- aider-chat (python312Packages.aider-chat)
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist (python312Packages.aider-chat.dist)
- alpaca
- chatblade
- chatblade.dist
- checkov
- checkov.dist
- gpt-cli
- gpt-cli.dist
- imaginer
- lacus
- lacus.dist
- litellm
- litellm.dist
- llm
- openai (python313Packages.openai)
- openai.dist (python313Packages.openai.dist)
- pentestgpt
- pentestgpt.dist
- python312Packages.banks
- python312Packages.banks.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.fireworks-ai
- python312Packages.fireworks-ai.dist
- python312Packages.fnllm
- python312Packages.fnllm.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.jupysql
- python312Packages.jupysql-plugin
- python312Packages.jupysql-plugin.dist
- python312Packages.jupysql.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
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
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.litellm
- python312Packages.litellm.dist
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
- python312Packages.llm
- python312Packages.llm-anthropic
- python312Packages.llm-anthropic.dist
- python312Packages.llm-cmd
- python312Packages.llm-cmd.dist
- python312Packages.llm-command-r
- python312Packages.llm-command-r.dist
- python312Packages.llm-deepseek
- python312Packages.llm-deepseek.dist
- python312Packages.llm-docs
- python312Packages.llm-docs.dist
- python312Packages.llm-echo
- python312Packages.llm-echo.dist
- python312Packages.llm-fragments-github
- python312Packages.llm-fragments-github.dist
- python312Packages.llm-fragments-pypi
- python312Packages.llm-fragments-pypi.dist
- python312Packages.llm-fragments-reader
- python312Packages.llm-fragments-reader.dist
- python312Packages.llm-fragments-symbex
- python312Packages.llm-fragments-symbex.dist
- python312Packages.llm-gemini
- python312Packages.llm-gemini.dist
- python312Packages.llm-gguf
- python312Packages.llm-gguf.dist
- python312Packages.llm-git
- python312Packages.llm-git.dist
- python312Packages.llm-grok
- python312Packages.llm-grok.dist
- python312Packages.llm-groq
- python312Packages.llm-groq.dist
- python312Packages.llm-hacker-news
- python312Packages.llm-hacker-news.dist
- python312Packages.llm-jq
- python312Packages.llm-jq.dist
- python312Packages.llm-llama-server
- python312Packages.llm-llama-server.dist
- python312Packages.llm-mistral
- python312Packages.llm-mistral.dist
- python312Packages.llm-ollama
- python312Packages.llm-ollama.dist
- python312Packages.llm-openai-plugin
- python312Packages.llm-openai-plugin.dist
- python312Packages.llm-openrouter
- python312Packages.llm-openrouter.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.llm-templates-fabric
- python312Packages.llm-templates-fabric.dist
- python312Packages.llm-templates-github
- python312Packages.llm-templates-github.dist
- python312Packages.llm-tools-datasette
- python312Packages.llm-tools-datasette.dist
- python312Packages.llm-tools-quickjs
- python312Packages.llm-tools-quickjs.dist
- python312Packages.llm-tools-simpleeval
- python312Packages.llm-tools-simpleeval.dist
- python312Packages.llm-tools-sqlite
- python312Packages.llm-tools-sqlite.dist
- python312Packages.llm-venice
- python312Packages.llm-venice.dist
- python312Packages.llm-video-frames
- python312Packages.llm-video-frames.dist
- python312Packages.llm.dist
- python312Packages.llmx
- python312Packages.llmx.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.openai
- python312Packages.openai.dist
- python312Packages.ploomber-core
- python312Packages.ploomber-core.dist
- python312Packages.ploomber-extension
- python312Packages.ploomber-extension.dist
- python312Packages.posthog
- python312Packages.posthog.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python313Packages.banks
- python313Packages.banks.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.fireworks-ai
- python313Packages.fireworks-ai.dist
- python313Packages.fnllm
- python313Packages.fnllm.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.jupysql.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-text-splitters
- python313Packages.langchain-text-splitters.dist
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
- python313Packages.langsmith
- python313Packages.langsmith.dist
- python313Packages.litellm
- python313Packages.litellm.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index
- python313Packages.llama-index-agent-openai
- python313Packages.llama-index-agent-openai.dist
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-multi-modal-llms-openai.dist
- python313Packages.llama-index-program-openai
- python313Packages.llama-index-program-openai.dist
- python313Packages.llama-index-question-gen-openai
- python313Packages.llama-index-question-gen-openai.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.llm
- python313Packages.llm-anthropic
- python313Packages.llm-anthropic.dist
- python313Packages.llm-cmd
- python313Packages.llm-cmd.dist
- python313Packages.llm-command-r
- python313Packages.llm-command-r.dist
- python313Packages.llm-deepseek
- python313Packages.llm-deepseek.dist
- python313Packages.llm-docs
- python313Packages.llm-docs.dist
- python313Packages.llm-echo
- python313Packages.llm-echo.dist
- python313Packages.llm-fragments-github
- python313Packages.llm-fragments-github.dist
- python313Packages.llm-fragments-pypi
- python313Packages.llm-fragments-pypi.dist
- python313Packages.llm-fragments-reader
- python313Packages.llm-fragments-reader.dist
- python313Packages.llm-fragments-symbex
- python313Packages.llm-fragments-symbex.dist
- python313Packages.llm-gemini
- python313Packages.llm-gemini.dist
- python313Packages.llm-gguf
- python313Packages.llm-gguf.dist
- python313Packages.llm-git
- python313Packages.llm-git.dist
- python313Packages.llm-grok
- python313Packages.llm-grok.dist
- python313Packages.llm-groq
- python313Packages.llm-groq.dist
- python313Packages.llm-hacker-news
- python313Packages.llm-hacker-news.dist
- python313Packages.llm-jq
- python313Packages.llm-jq.dist
- python313Packages.llm-llama-server
- python313Packages.llm-llama-server.dist
- python313Packages.llm-mistral
- python313Packages.llm-mistral.dist
- python313Packages.llm-ollama
- python313Packages.llm-ollama.dist
- python313Packages.llm-openai-plugin
- python313Packages.llm-openai-plugin.dist
- python313Packages.llm-openrouter
- python313Packages.llm-openrouter.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.llm-templates-fabric
- python313Packages.llm-templates-fabric.dist
- python313Packages.llm-templates-github
- python313Packages.llm-templates-github.dist
- python313Packages.llm-tools-datasette
- python313Packages.llm-tools-datasette.dist
- python313Packages.llm-tools-quickjs
- python313Packages.llm-tools-quickjs.dist
- python313Packages.llm-tools-simpleeval
- python313Packages.llm-tools-simpleeval.dist
- python313Packages.llm-tools-sqlite
- python313Packages.llm-tools-sqlite.dist
- python313Packages.llm-venice
- python313Packages.llm-venice.dist
- python313Packages.llm-video-frames
- python313Packages.llm-video-frames.dist
- python313Packages.llm.dist
- python313Packages.llmx
- python313Packages.llmx.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python313Packages.ploomber-extension
- python313Packages.ploomber-extension.dist
- python313Packages.posthog
- python313Packages.posthog.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- seagoat
- seagoat.dist
- shell-genie
- shell-genie.dist
- shell-gpt
- shell-gpt.dist
- sploitscan
- sploitscan.dist
- textlsp
- textlsp.dist
- tftui
- tftui.dist

---

Error logs: `aarch64-darwin`

python312Packages.langchain-openai
<pre>Name (time in ms)          Min                 Max                Mean             StdDev              Median                IQR            Outliers       OPS            Rounds  Iterations
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
test_init_time          5.1991 (1.0)       32.3590 (3.35)       6.4190 (1.01)      2.3194 (2.92)       6.2168 (1.00)      0.5965 (1.02)          1;1  155.7871 (0.99)        131           1
test_init_time          5.2457 (1.01)       9.6663 (1.0)        6.3246 (1.0)       0.7938 (1.0)        6.1934 (1.0)       0.5831 (1.0)         20;10  158.1134 (1.0)         160           1
test_init_time        238.4464 (45.86)    317.5350 (32.85)    261.9837 (41.42)    32.7391 (41.25)    244.2861 (39.44)    35.9194 (61.60)         1;0    3.8170 (0.02)          5           1
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
============================= slowest 5 durations ==============================
2.88s call     tests/unit_tests/chat_models/test_azure_standard.py::TestOpenAIStandard::test_init_time
1.03s call     tests/unit_tests/chat_models/test_responses_standard.py::TestOpenAIResponses::test_init_time
0.86s call     tests/unit_tests/chat_models/test_base_standard.py::TestOpenAIStandard::test_init_time
0.33s call     tests/unit_tests/chat_models/test_azure.py::test_initialize_azure_openai
0.06s call     tests/unit_tests/llms/test_base.py::test_openai_model_param
=========================== short test summary info ============================
FAILED tests/unit_tests/chat_models/test_base.py::test__construct_lc_result_from_responses_api_web_search_response - pydantic_core._pydantic_core.ValidationError: 1 validation error for Respon...
FAILED tests/unit_tests/chat_models/test_base.py::test__construct_lc_result_from_responses_api_mixed_search_responses - pydantic_core._pydantic_core.ValidationError: 1 validation error for Respon...
===== 2 failed, 189 passed, 37 deselected, 1 xpassed, 30 warnings in 8.04s =====</pre>

python313Packages.langchain-openai
<pre>Name (time in ms)          Min                 Max                Mean             StdDev              Median                IQR            Outliers       OPS            Rounds  Iterations
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
test_init_time          5.0695 (1.0)       37.9808 (4.85)       6.4776 (1.05)      2.7117 (4.86)       6.0235 (1.0)       0.7595 (1.04)         6;10  154.3772 (0.95)        152           1
test_init_time          5.0949 (1.01)       7.8264 (1.0)        6.1851 (1.0)       0.5578 (1.0)        6.1466 (1.02)      0.7281 (1.0)          60;3  161.6784 (1.0)         185           1
test_init_time        234.8459 (46.33)    288.9075 (36.91)    262.7729 (42.48)    25.9243 (46.48)    271.7782 (45.12)    48.9838 (67.28)         3;0    3.8056 (0.02)          5           1
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
============================= slowest 5 durations ==============================
2.88s call     tests/unit_tests/chat_models/test_azure_standard.py::TestOpenAIStandard::test_init_time
1.16s call     tests/unit_tests/chat_models/test_base_standard.py::TestOpenAIStandard::test_init_time
1.00s call     tests/unit_tests/chat_models/test_responses_standard.py::TestOpenAIResponses::test_init_time
0.31s call     tests/unit_tests/chat_models/test_azure.py::test_initialize_azure_openai
0.06s call     tests/unit_tests/embeddings/test_base_standard.py::TestOpenAIStandard::test_init_from_env
=========================== short test summary info ============================
FAILED tests/unit_tests/chat_models/test_base.py::test__construct_lc_result_from_responses_api_web_search_response - pydantic_core._pydantic_core.ValidationError: 1 validation error for Respon...
FAILED tests/unit_tests/chat_models/test_base.py::test__construct_lc_result_from_responses_api_mixed_search_responses - pydantic_core._pydantic_core.ValidationError: 1 validation error for Respon...
===== 2 failed, 189 passed, 37 deselected, 1 xpassed, 30 warnings in 8.12s =====</pre>
