From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tenacity: 9.1.2 -> 9.1.4
Date: Fri, 05 Sep 2025 16:27:10 +0000
Message-ID: <403127.c3258955952@nixpkgs.nixlore.dev>
In-Reply-To: <403127@nixpkgs.nixlore.dev>
References: <403127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403127#issuecomment-3258955952
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403127`
Commit: `ddc55aa3913b8d36b2e9b90b9117a9fe30132b68`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist
- home-assistant-component-tests.linear_garage_door
- python312Packages.orange-widget-base
- python312Packages.orange-widget-base.dist
- python313Packages.orange-widget-base
- python313Packages.orange-widget-base.dist

  :x: 41 packages failed to build:

- frigate
- irrd
- irrd.dist
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.e3-core
- python312Packages.e3-core.dist
- python312Packages.e3-testsuite
- python312Packages.e3-testsuite.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.lm-eval
- python312Packages.lm-eval.dist
- python312Packages.orange-canvas-core
- python312Packages.orange-canvas-core.dist
- python312Packages.osxphotos
- python312Packages.osxphotos.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.atopile
- python313Packages.atopile.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.e3-core
- python313Packages.e3-core.dist
- python313Packages.e3-testsuite
- python313Packages.e3-testsuite.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.orange-canvas-core
- python313Packages.orange-canvas-core.dist
- python313Packages.osxphotos
- python313Packages.osxphotos.dist
- python313Packages.vector
- python313Packages.vector.dist

  :white_check_mark: 818 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- anime-downloader
- anime-downloader.dist
- authentik
- backblaze-b2
- backblaze-b2.dist
- bikeshed
- bikeshed.dist
- calibre-web
- calibre-web.dist
- conkeyscan
- conkeyscan.dist
- cryptop
- cryptop.dist
- dbx
- dbx.dist
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- fittrackee
- fittrackee.dist
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- git-annex-remote-googledrive
- git-annex-remote-googledrive.dist
- gitingest (python313Packages.gitingest)
- gitingest.dist (python313Packages.gitingest.dist)
- glitchtip
- gpt-cli
- gpt-cli.dist
- home-assistant-component-tests.aosmith
- home-assistant-component-tests.azure_data_explorer
- home-assistant-component-tests.daikin
- home-assistant-component-tests.devolo_home_network
- home-assistant-component-tests.doorbird
- home-assistant-component-tests.enphase_envoy
- home-assistant-component-tests.google_generative_ai_conversation
- home-assistant-component-tests.home_connect
- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- home-assistant-component-tests.nam
- home-assistant-component-tests.nextdns
- home-assistant-component-tests.nibe_heatpump
- home-assistant-component-tests.nice_go
- home-assistant-component-tests.nws
- home-assistant-component-tests.smart_meter_texas
- home-assistant-component-tests.v2c
- home-assistant-component-tests.yolink
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- litellm
- litellm.dist
- luigi
- luigi.dist
- mcp-nixos
- mcp-nixos.dist
- mcp-proxy
- mcp-proxy.dist
- miracle-wm
- mlflow-server
- mlflow-server.dist
- mnamer
- mnamer.dist
- newelle
- octoprint
- octoprint.dist
- offat
- offat.dist
- open-webui
- open-webui.dist
- oterm
- oterm.dist
- paperless-ngx
- paperless-ngx.dist
- pentestgpt
- pentestgpt.dist
- piston-cli
- piston-cli.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- pyfa
- python312Packages.aiohomeconnect
- python312Packages.aiohomeconnect.dist
- python312Packages.aiokef
- python312Packages.aiokef.dist
- python312Packages.apache-beam
- python312Packages.apache-beam.dist
- python312Packages.asf-search
- python312Packages.asf-search.dist
- python312Packages.azure-kusto-ingest
- python312Packages.azure-kusto-ingest.dist
- python312Packages.bash-kernel
- python312Packages.bash-kernel.dist
- python312Packages.celery
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
- python312Packages.celery-singleton
- python312Packages.celery-singleton.dist
- python312Packages.celery.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.cloudpathlib
- python312Packages.cloudpathlib.dist
- python312Packages.cohere
- python312Packages.cohere.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.devolo-plc-api
- python312Packages.devolo-plc-api.dist
- python312Packages.django-celery-beat
- python312Packages.django-celery-beat.dist
- python312Packages.django-celery-email
- python312Packages.django-celery-email.dist
- python312Packages.django-celery-results
- python312Packages.django-celery-results.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.django-google-analytics-app
- python312Packages.django-google-analytics-app.dist
- python312Packages.django-health-check
- python312Packages.django-health-check.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.django-raster
- python312Packages.django-raster.dist
- python312Packages.djmail
- python312Packages.djmail.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.doorbirdpy
- python312Packages.doorbirdpy.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-task
- python312Packages.dvc-task.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.etcd3
- python312Packages.etcd3.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.fireworks-ai
- python312Packages.fireworks-ai.dist
- python312Packages.flask-limiter
- python312Packages.flask-limiter.dist
- python312Packages.flower
- python312Packages.flower.dist
- python312Packages.fnllm
- python312Packages.fnllm.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.gitingest
- python312Packages.gitingest.dist
- python312Packages.google-genai
- python312Packages.google-genai.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.httpx-sse
- python312Packages.httpx-sse.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.kserve
- python312Packages.kserve.dist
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
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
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
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python312Packages.langgraph-sdk
- python312Packages.langgraph-sdk.dist
- python312Packages.langgraph.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.limits
- python312Packages.limits.dist
- python312Packages.linear-garage-door
- python312Packages.linear-garage-door.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
- python312Packages.llama-index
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
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.llm-command-r
- python312Packages.llm-command-r.dist
- python312Packages.llm-grok
- python312Packages.llm-grok.dist
- python312Packages.llm-mistral
- python312Packages.llm-mistral.dist
- python312Packages.llmx
- python312Packages.llmx.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.nettigo-air-monitor
- python312Packages.nettigo-air-monitor.dist
- python312Packages.nextdns
- python312Packages.nextdns.dist
- python312Packages.nibe
- python312Packages.nibe.dist
- python312Packages.nice-go
- python312Packages.nice-go.dist
- python312Packages.openai-agents
- python312Packages.openai-agents.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.papermill
- python312Packages.papermill.dist
- python312Packages.py-aosmith
- python312Packages.py-aosmith.dist
- python312Packages.pyathena
- python312Packages.pyathena.dist
- python312Packages.pydaikin
- python312Packages.pydaikin.dist
- python312Packages.pyenphase
- python312Packages.pyenphase.dist
- python312Packages.pyiceberg
- python312Packages.pyiceberg.dist
- python312Packages.pynws
- python312Packages.pynws.dist
- python312Packages.pysychonaut
- python312Packages.pysychonaut.dist
- python312Packages.pytest-celery
- python312Packages.pytest-celery.dist
- python312Packages.pytest-selenium
- python312Packages.pytest-selenium.dist
- python312Packages.pytrydan
- python312Packages.pytrydan.dist
- python312Packages.qcs-api-client
- python312Packages.qcs-api-client.dist
- python312Packages.requests-cache
- python312Packages.requests-cache.dist
- python312Packages.safety
- python312Packages.safety.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.slowapi
- python312Packages.slowapi.dist
- python312Packages.smart-meter-texas
- python312Packages.smart-meter-texas.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.spacy
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-curated-transformers.dist
- python312Packages.spacy-loggers
- python312Packages.spacy-loggers.dist
- python312Packages.spacy-lookups-data
- python312Packages.spacy-lookups-data.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.spacy.dist
- python312Packages.sse-starlette
- python312Packages.sse-starlette.dist
- python312Packages.st-pages
- python312Packages.st-pages.dist
- python312Packages.stamina
- python312Packages.stamina.dist
- python312Packages.streamlit
- python312Packages.streamlit.dist
- python312Packages.swh-auth
- python312Packages.swh-auth.dist
- python312Packages.swh-core
- python312Packages.swh-core.dist
- python312Packages.swh-export
- python312Packages.swh-export.dist
- python312Packages.swh-journal
- python312Packages.swh-journal.dist
- python312Packages.swh-objstorage
- python312Packages.swh-objstorage.dist
- python312Packages.swh-scanner
- python312Packages.swh-scanner.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.swh-storage
- python312Packages.swh-storage.dist
- python312Packages.swh-web-client
- python312Packages.swh-web-client.dist
- python312Packages.tenacity
- python312Packages.tenacity.dist
- python312Packages.tenant-schemas-celery
- python312Packages.tenant-schemas-celery.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.teslajsonpy
- python312Packages.teslajsonpy.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.tvdb-api
- python312Packages.tvdb-api.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.weasel
- python312Packages.weasel.dist
- python312Packages.yolink-api
- python312Packages.yolink-api.dist
- python313Packages.aiohomeconnect
- python313Packages.aiohomeconnect.dist
- python313Packages.aiokef
- python313Packages.aiokef.dist
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.asf-search
- python313Packages.asf-search.dist
- python313Packages.azure-kusto-ingest
- python313Packages.azure-kusto-ingest.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.cloudpathlib
- python313Packages.cloudpathlib.dist
- python313Packages.cohere
- python313Packages.cohere.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.devolo-plc-api
- python313Packages.devolo-plc-api.dist
- python313Packages.django-celery-beat
- python313Packages.django-celery-beat.dist
- python313Packages.django-celery-email
- python313Packages.django-celery-email.dist
- python313Packages.django-celery-results
- python313Packages.django-celery-results.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.django-google-analytics-app
- python313Packages.django-google-analytics-app.dist
- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.django-raster
- python313Packages.django-raster.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.doorbirdpy
- python313Packages.doorbirdpy.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.etcd3
- python313Packages.etcd3.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.fireworks-ai
- python313Packages.fireworks-ai.dist
- python313Packages.flask-limiter
- python313Packages.flask-limiter.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.fnllm
- python313Packages.fnllm.dist
- python313Packages.google-genai
- python313Packages.google-genai.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.httpx-sse
- python313Packages.httpx-sse.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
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
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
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
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-sdk
- python313Packages.langgraph-sdk.dist
- python313Packages.langgraph.dist
- python313Packages.langsmith
- python313Packages.langsmith.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.limits
- python313Packages.limits.dist
- python313Packages.linear-garage-door
- python313Packages.linear-garage-door.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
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
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.llm-command-r
- python313Packages.llm-command-r.dist
- python313Packages.llm-grok
- python313Packages.llm-grok.dist
- python313Packages.llm-mistral
- python313Packages.llm-mistral.dist
- python313Packages.llmx
- python313Packages.llmx.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nettigo-air-monitor
- python313Packages.nettigo-air-monitor.dist
- python313Packages.nextdns
- python313Packages.nextdns.dist
- python313Packages.nibe
- python313Packages.nibe.dist
- python313Packages.nice-go
- python313Packages.nice-go.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python313Packages.py-aosmith
- python313Packages.py-aosmith.dist
- python313Packages.pyathena
- python313Packages.pyathena.dist
- python313Packages.pydaikin
- python313Packages.pydaikin.dist
- python313Packages.pyenphase
- python313Packages.pyenphase.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.pynws
- python313Packages.pynws.dist
- python313Packages.pysychonaut
- python313Packages.pysychonaut.dist
- python313Packages.pytest-celery
- python313Packages.pytest-celery.dist
- python313Packages.pytest-selenium
- python313Packages.pytest-selenium.dist
- python313Packages.pytrydan
- python313Packages.pytrydan.dist
- python313Packages.qcs-api-client
- python313Packages.qcs-api-client.dist
- python313Packages.requests-cache
- python313Packages.requests-cache.dist
- safety-cli (python313Packages.safety)
- safety-cli.dist (python313Packages.safety.dist)
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.slowapi
- python313Packages.slowapi.dist
- python313Packages.smart-meter-texas
- python313Packages.smart-meter-texas.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.sse-starlette
- python313Packages.sse-starlette.dist
- python313Packages.st-pages
- python313Packages.st-pages.dist
- python313Packages.stamina
- python313Packages.stamina.dist
- streamlit (python313Packages.streamlit)
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python313Packages.tenacity
- python313Packages.tenacity.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- python313Packages.teslajsonpy
- python313Packages.teslajsonpy.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.tvdb-api
- python313Packages.tvdb-api.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.weasel
- python313Packages.weasel.dist
- python313Packages.yolink-api
- python313Packages.yolink-api.dist
- rapid-photo-downloader
- rapid-photo-downloader.dist
- rembg
- rembg.dist
- sbomnix
- sbomnix.dist
- seagoat
- seagoat.dist
- shell-gpt
- shell-gpt.dist
- sway-assign-cgroups
- theharvester
- theharvester.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- weblate
- weblate.dist
- weblate.static
- xeus-cling

---

Error logs: `x86_64-linux`

frigate
<pre>
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_detect_raw_given_tensor_input_should_return_api_detect_raw_result
  /build/frigate-0.16.0-source/frigate/test/test_object_detector.py:47: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
    detector_config=parse_obj_as(DetectorConfig, {&quot;type&quot;: &quot;cpu&quot;, &quot;model&quot;: {}})

frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
  /build/frigate-0.16.0-source/frigate/test/test_object_detector.py:22: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
    test_cfg = parse_obj_as(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED frigate/test/test_http.py::TestHttp::test_recordings - assert []
==== 1 failed, 164 passed, 1 deselected, 1912 warnings in 104.26s (0:01:44) ====</pre>

python312Packages.celery-redbeat
<pre>Traceback (most recent call last):
  File &quot;/build/source/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
  File &quot;setup.py&quot;, line 6, in &lt;module&gt;
    setuptools.setup(setup_requires=[&#x27;pbr&#x27;], pbr=True)
  File &quot;/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/__init__.py&quot;, line 114, in setup
    _install_setup_requires(attrs)
  File &quot;/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/__init__.py&quot;, line 87, in _install_setup_requires
    _fetch_build_eggs(dist)
  File &quot;/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/__init__.py&quot;, line 92, in _fetch_build_eggs
    dist.fetch_build_eggs(dist.setup_requires)
  File &quot;/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py&quot;, line 766, in fetch_build_eggs
    return _fetch_build_eggs(self, requires)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/installer.py&quot;, line 54, in _fetch_build_eggs
    resolved_dists = [_fetch_build_egg_no_warn(dist, req) for req in needed_reqs]
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/installer.py&quot;, line 123, in _fetch_build_egg_no_warn
    raise DistutilsError(str(e)) from e
distutils.errors.DistutilsError: Command &#x27;[&#x27;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12&#x27;, &#x27;-m&#x27;, &#x27;pip&#x27;, &#x27;--disable-pip-version-check&#x27;, &#x27;wheel&#x27;, &#x27;--no-deps&#x27;, &#x27;-w&#x27;, &#x27;/build/tmp9ejr8sag&#x27;, &#x27;--quiet&#x27;, &#x27;pbr&#x27;]&#x27; returned non-zero exit status 1.</pre>

python312Packages.e3-core
<pre>adding &#x27;e3/store/cache/backends/base.py&#x27;
adding &#x27;e3/store/cache/backends/filecache.py&#x27;
adding &#x27;e3/vcs/__init__.py&#x27;
adding &#x27;e3/vcs/git.py&#x27;
adding &#x27;e3/vcs/svn.py&#x27;
adding &#x27;e3_core-22.10.dist-info/licenses/COPYING3&#x27;
adding &#x27;e3_core-22.10.dist-info/METADATA&#x27;
adding &#x27;e3_core-22.10.dist-info/WHEEL&#x27;
adding &#x27;e3_core-22.10.dist-info/entry_points.txt&#x27;
adding &#x27;e3_core-22.10.dist-info/top_level.txt&#x27;
adding &#x27;e3_core-22.10.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built e3_core-22.10-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for e3_core-22.10-py3-none-any.whl
  - resolvelib not installed</pre>

python312Packages.lm-eval
<pre>adding &#x27;lm_eval/tasks/xwinograd/xwinograd_jp.yaml&#x27;
adding &#x27;lm_eval/tasks/xwinograd/xwinograd_pt.yaml&#x27;
adding &#x27;lm_eval/tasks/xwinograd/xwinograd_ru.yaml&#x27;
adding &#x27;lm_eval/tasks/xwinograd/xwinograd_zh.yaml&#x27;
adding &#x27;lm_eval-0.4.9.1.dist-info/licenses/LICENSE.md&#x27;
adding &#x27;lm_eval-0.4.9.1.dist-info/METADATA&#x27;
adding &#x27;lm_eval-0.4.9.1.dist-info/WHEEL&#x27;
adding &#x27;lm_eval-0.4.9.1.dist-info/entry_points.txt&#x27;
adding &#x27;lm_eval-0.4.9.1.dist-info/top_level.txt&#x27;
adding &#x27;lm_eval-0.4.9.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built lm_eval-0.4.9.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 42 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lm_eval-0.4.9.1-py3-none-any.whl
  - datasets&lt;4.0,&gt;=2.16.0 not satisfied by version 4.0.0</pre>

python312Packages.orange-canvas-core
<pre>adding &#x27;orangecanvas/utils/tests/test_qinvoke.py&#x27;
adding &#x27;orangecanvas/utils/tests/test_qobjref.py&#x27;
adding &#x27;orangecanvas/utils/tests/test_resources.py&#x27;
adding &#x27;orangecanvas/utils/tests/test_settings.py&#x27;
adding &#x27;orangecanvas/utils/tests/test_shtools.py&#x27;
adding &#x27;orangecanvas/utils/tests/test_utils.py&#x27;
adding &#x27;orange_canvas_core-0.2.6.dist-info/METADATA&#x27;
adding &#x27;orange_canvas_core-0.2.6.dist-info/WHEEL&#x27;
adding &#x27;orange_canvas_core-0.2.6.dist-info/top_level.txt&#x27;
adding &#x27;orange_canvas_core-0.2.6.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built orange_canvas_core-0.2.6-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 57 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for orange_canvas_core-0.2.6-py3-none-any.whl
  - truststore not installed</pre>

python312Packages.osxphotos
<pre>adding &#x27;osxphotos-0.72.1.dist-info/METADATA&#x27;
adding &#x27;osxphotos-0.72.1.dist-info/WHEEL&#x27;
adding &#x27;osxphotos-0.72.1.dist-info/entry_points.txt&#x27;
adding &#x27;osxphotos-0.72.1.dist-info/top_level.txt&#x27;
adding &#x27;osxphotos-0.72.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built osxphotos-0.72.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/osxphotos-0.72.1...OK
Repacking wheel as ./osxphotos-0.72.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for osxphotos-0.72.1-py3-none-any.whl
  - rich&lt;14.0.0,&gt;=13.5.2 not satisfied by version 14.1.0
  - utitools not installed
  - whenever not installed</pre>

python313Packages.celery-redbeat
<pre>  File &quot;setup.py&quot;, line 6, in &lt;module&gt;
    setuptools.setup(setup_requires=[&#x27;pbr&#x27;], pbr=True)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/__init__.py&quot;, line 114, in setup
    _install_setup_requires(attrs)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/__init__.py&quot;, line 87, in _install_setup_requires
    _fetch_build_eggs(dist)
    ~~~~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/__init__.py&quot;, line 92, in _fetch_build_eggs
    dist.fetch_build_eggs(dist.setup_requires)
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 766, in fetch_build_eggs
    return _fetch_build_eggs(self, requires)
  File &quot;/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/installer.py&quot;, line 54, in _fetch_build_eggs
    resolved_dists = [_fetch_build_egg_no_warn(dist, req) for req in needed_reqs]
                      ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File &quot;/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/installer.py&quot;, line 123, in _fetch_build_egg_no_warn
    raise DistutilsError(str(e)) from e
distutils.errors.DistutilsError: Command &#x27;[&#x27;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;pip&#x27;, &#x27;--disable-pip-version-check&#x27;, &#x27;wheel&#x27;, &#x27;--no-deps&#x27;, &#x27;-w&#x27;, &#x27;/build/tmp_me7fci3&#x27;, &#x27;--quiet&#x27;, &#x27;pbr&#x27;]&#x27; returned non-zero exit status 1.</pre>

python313Packages.lm-eval
<pre>adding &#x27;lm_eval/tasks/xwinograd/xwinograd_jp.yaml&#x27;
adding &#x27;lm_eval/tasks/xwinograd/xwinograd_pt.yaml&#x27;
adding &#x27;lm_eval/tasks/xwinograd/xwinograd_ru.yaml&#x27;
adding &#x27;lm_eval/tasks/xwinograd/xwinograd_zh.yaml&#x27;
adding &#x27;lm_eval-0.4.9.1.dist-info/licenses/LICENSE.md&#x27;
adding &#x27;lm_eval-0.4.9.1.dist-info/METADATA&#x27;
adding &#x27;lm_eval-0.4.9.1.dist-info/WHEEL&#x27;
adding &#x27;lm_eval-0.4.9.1.dist-info/entry_points.txt&#x27;
adding &#x27;lm_eval-0.4.9.1.dist-info/top_level.txt&#x27;
adding &#x27;lm_eval-0.4.9.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built lm_eval-0.4.9.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 44 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lm_eval-0.4.9.1-py3-none-any.whl
  - datasets&lt;4.0,&gt;=2.16.0 not satisfied by version 4.0.0</pre>

python313Packages.orange-canvas-core
<pre>adding &#x27;orangecanvas/utils/tests/test_qinvoke.py&#x27;
adding &#x27;orangecanvas/utils/tests/test_qobjref.py&#x27;
adding &#x27;orangecanvas/utils/tests/test_resources.py&#x27;
adding &#x27;orangecanvas/utils/tests/test_settings.py&#x27;
adding &#x27;orangecanvas/utils/tests/test_shtools.py&#x27;
adding &#x27;orangecanvas/utils/tests/test_utils.py&#x27;
adding &#x27;orange_canvas_core-0.2.6.dist-info/METADATA&#x27;
adding &#x27;orange_canvas_core-0.2.6.dist-info/WHEEL&#x27;
adding &#x27;orange_canvas_core-0.2.6.dist-info/top_level.txt&#x27;
adding &#x27;orange_canvas_core-0.2.6.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built orange_canvas_core-0.2.6-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 58 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for orange_canvas_core-0.2.6-py3-none-any.whl
  - truststore not installed</pre>
