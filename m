From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.openai: 1.82.0 -> 1.86.0
Date: Tue, 27 May 2025 12:58:42 +0000
Message-ID: <408823.c2912424256@nixpkgs.nixlore.dev>
In-Reply-To: <408823@nixpkgs.nixlore.dev>
References: <408823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408823#issuecomment-2912424256
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408823`
Commit: `52e5d83f69466b4ddd6b565dd5710910e7eddbb6`

---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist
- python312Packages.great-expectations
- python312Packages.great-expectations.dist
- python312Packages.haystack-ai
- python312Packages.haystack-ai.dist
- python313Packages.great-expectations
- python313Packages.great-expectations.dist
- python313Packages.haystack-ai
- python313Packages.haystack-ai.dist

  :x: 30 packages failed to build:

- frigate
- home-assistant-component-tests.openai_conversation
- private-gpt
- private-gpt.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.llama-index
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-agent-openai.dist
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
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
- python312Packages.llama-index.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.vllm
- python313Packages.vllm.dist

  :white_check_mark: 325 packages built:

- aider-chat (python312Packages.aider-chat)
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist (python312Packages.aider-chat.dist)
- alpaca
- chatblade
- chatblade.dist
- checkov
- checkov.dist
- gnome-frog
- gpt-cli
- gpt-cli.dist
- imaginer
- lacus
- lacus.dist
- litellm
- litellm.dist
- llm (python312Packages.llm)
- llm.dist (python312Packages.llm.dist)
- mealie
- mealie.dist
- mlflow-server
- mlflow-server.dist
- open-interpreter (python312Packages.open-interpreter)
- open-interpreter.dist (python312Packages.open-interpreter.dist)
- open-webui
- open-webui.dist
- openai (python312Packages.openai)
- openai.dist (python312Packages.openai.dist)
- pentestgpt
- pentestgpt.dist
- python312Packages.banks
- python312Packages.banks.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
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
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.litellm
- python312Packages.litellm.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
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
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.llm-anthropic
- python312Packages.llm-anthropic.dist
- python312Packages.llm-cmd
- python312Packages.llm-cmd.dist
- python312Packages.llm-gemini
- python312Packages.llm-gemini.dist
- python312Packages.llm-gguf
- python312Packages.llm-gguf.dist
- python312Packages.llm-jq
- python312Packages.llm-jq.dist
- python312Packages.llm-ollama
- python312Packages.llm-ollama.dist
- python312Packages.llm-openai-plugin
- python312Packages.llm-openai-plugin.dist
- python312Packages.llmx
- python312Packages.llmx.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.ploomber-core
- python312Packages.ploomber-core.dist
- python312Packages.ploomber-extension
- python312Packages.ploomber-extension.dist
- python312Packages.posthog
- python312Packages.posthog.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.banks
- python313Packages.banks.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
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
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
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
- python313Packages.langsmith
- python313Packages.langsmith.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.litellm
- python313Packages.litellm.dist
- python313Packages.llm
- python313Packages.llm-anthropic
- python313Packages.llm-anthropic.dist
- python313Packages.llm-cmd
- python313Packages.llm-cmd.dist
- python313Packages.llm-gemini
- python313Packages.llm-gemini.dist
- python313Packages.llm-gguf
- python313Packages.llm-gguf.dist
- python313Packages.llm-jq
- python313Packages.llm-jq.dist
- python313Packages.llm-ollama
- python313Packages.llm-ollama.dist
- python313Packages.llm-openai-plugin
- python313Packages.llm-openai-plugin.dist
- python313Packages.llm.dist
- python313Packages.llmx
- python313Packages.llmx.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.open-interpreter
- python313Packages.open-interpreter.dist
- python313Packages.openai
- python313Packages.openai.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python313Packages.ploomber-extension
- python313Packages.ploomber-extension.dist
- python313Packages.posthog
- python313Packages.posthog.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.txtai
- python313Packages.txtai.dist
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
- vectorcode
- vectorcode.dist

---

Error logs: `x86_64-linux`

frigate
<pre>frigate/test/test_object_detector.py::TestLocalObjectDetector::test_detect_raw_given_tensor_input_should_return_api_detect_raw_result
  /build/frigate-0.15.1-source/frigate/test/test_object_detector.py:47: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
    detector_config=parse_obj_as(DetectorConfig, {"type": "cpu", "model": {}})

frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
  /build/frigate-0.15.1-source/frigate/test/test_object_detector.py:22: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
    test_cfg = parse_obj_as(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED frigate/test/test_http.py::TestHttp::test_recordings - assert []
==== 1 failed, 165 passed, 1 deselected, 1837 warnings in 161.30s (0:02:41) ====</pre>

home-assistant-component-tests.openai_conversation
<pre>        __loader__ = <_pytest.assertion.rewrite.AssertionRewritingHook object at 0x7ffff6987a10>
        __name__   = 'tests.components.openai_conversation.test_conversation'
        __package__ = 'tests.components.openai_conversation'
        __spec__   = ModuleSpec(name='tests.components.openai_conversation.test_conversation', loader=<_pytest.assertion.rewrite.AssertionRewritingHook object at 0x7ffff6987a10>, origin='/build/source/tests/components/openai_conversation/test_conversation.py')
        async_expose_entity = <function async_expose_entity at 0x7ffff025b1a0>
        async_setup_component = <function async_setup_component at 0x7ffff2bcfb00>
        conversation = <module 'homeassistant.components.conversation' from '/build/source/homeassistant/components/conversation/__init__.py'>
        httpx      = <module 'httpx' from '/nix/store/k899c4j4l4hnf5rmjzfz7qx40b4h0vqn-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/__init__.py'>
        intent     = <module 'homeassistant.helpers.intent' from '/build/source/homeassistant/helpers/intent.py'>
        mock_chat_log = <function mock_chat_log at 0x7fffee906a20>
        mock_create_stream = <function mock_create_stream at 0x7fffee906660>
        patch      = <function patch at 0x7ffff560f6a0>
        pytest     = <module 'pytest' from '/nix/store/hkfyg5vls2farazb6vvvaqmnzdzi79xm-python3.13-pytest-8.3.5/lib/python3.13/site-packages/pytest/__init__.py'>
        test_entity = <function test_entity at 0x7fffee907100>
        test_error_handling = <function test_error_handling at 0x7fffee907240>
        test_incomplete_response = <function test_incomplete_response at 0x7fffee9072e0>
=========================== short test summary info ============================
ERROR tests/components/openai_conversation/test_conversation.py - pydantic_core._pydantic_core.ValidationError: 1 validation error for Respon...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.62s ===============================</pre>

python312Packages.llama-index-llms-openai
<pre>@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: llama_index.llms.openai
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/c4616npk0z1xvdn9xkzq78zqddjlg0zi-python3.12-llama-index-llms-openai-0.3.42/lib/python3.12/site-packages/llama_index/llms/openai/__init__.py", line 2, in <module>
    from llama_index.llms.openai.responses import OpenAIResponses
  File "/nix/store/c4616npk0z1xvdn9xkzq78zqddjlg0zi-python3.12-llama-index-llms-openai-0.3.42/lib/python3.12/site-packages/llama_index/llms/openai/responses.py", line 6, in <module>
    from openai.types.responses import (
ImportError: cannot import name 'ResponseTextAnnotationDeltaEvent' from 'openai.types.responses' (/nix/store/dy3fy6ddf70wzajmbmiw2jfpvdrvw08y-python3.12-openai-1.82.0/lib/python3.12/site-packages/openai/types/responses/__init__.py). Did you mean: 'ResponseOutputTextAnnotationAddedEvent'?</pre>

vllm
<pre>        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating vllm.egg-info
writing vllm.egg-info/PKG-INFO
writing dependency_links to vllm.egg-info/dependency_links.txt
writing entry points to vllm.egg-info/entry_points.txt
writing requirements to vllm.egg-info/requires.txt
writing top-level names to vllm.egg-info/top_level.txt
writing manifest file 'vllm.egg-info/SOURCES.txt'
reading manifest file 'vllm.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'vllm.egg-info/SOURCES.txt'

ERROR Missing dependencies:
	torch==2.6.0</pre>
