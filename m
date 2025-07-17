From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-core: 0.3.66 -> 0.3.72
Date: Thu, 17 Jul 2025 21:45:38 +0000
Message-ID: <423297.c3085620862@nixpkgs.nixlore.dev>
In-Reply-To: <423297@nixpkgs.nixlore.dev>
References: <423297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423297#issuecomment-3085620862
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423297`
Commit: `6ac2614c7fd282da005a361cf07ddf24d56c89cf`

---
### `aarch64-darwin`

  :x: 14 packages failed to build:

- pentestgpt
- pentestgpt.dist
- python312Packages.langchain
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain.dist
- python313Packages.langchain
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain.dist

  :white_check_mark: 110 packages built:

- mlflow-server
- mlflow-server.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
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
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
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
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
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

Error logs: `aarch64-darwin`

python312Packages.langchain
<pre>=========================== short test summary info ============================
FAILED tests/unit_tests/callbacks/test_file.py::test_filecallback - AssertionError: assert '\n\n> Entering new FakeChain chain...\n\n> Finished chain.\n' == '\n\n\x1b[1m> Entering new FakeChain chain...\x1b[0m\n\n\x1b[1m> Finished chain.\x1b[0m\n'

  - > Entering new FakeChain chain...
  ? ----                                 ----
  + > Entering new FakeChain chain...

  - > Finished chain.
  ? ----                 ----
  + > Finished chain.
FAILED tests/unit_tests/indexes/test_hashed_document.py::test_hashed_document_hashing - NotImplementedError: _HashedDocument is an internal abstraction that was deprecated in  langchain-core 0.3.63. This abstraction is marked as private and  should not have been used directly. If you are seeing this error, please  update your code appropriately.
FAILED tests/unit_tests/indexes/test_hashed_document.py::test_hashing_with_missing_content - NotImplementedError: _HashedDocument is an internal abstraction that was deprecated in  langchain-core 0.3.63. This abstraction is marked as private and  should not have been used directly. If you are seeing this error, please  update your code appropriately.
FAILED tests/unit_tests/indexes/test_hashed_document.py::test_uid_auto_assigned_to_hash - NotImplementedError: _HashedDocument is an internal abstraction that was deprecated in  langchain-core 0.3.63. This abstraction is marked as private and  should not have been used directly. If you are seeing this error, please  update your code appropriately.
FAILED tests/unit_tests/indexes/test_hashed_document.py::test_to_document - NotImplementedError: _HashedDocument is an internal abstraction that was deprecated in  langchain-core 0.3.63. This abstraction is marked as private and  should not have been used directly. If you are seeing this error, please  update your code appropriately.
FAILED tests/unit_tests/indexes/test_hashed_document.py::test_from_document - AttributeError: type object '_HashedDocument' has no attribute 'from_document'
FAILED tests/unit_tests/indexes/test_indexing.py::test_indexing_custom_batch_size - AttributeError: type object '_HashedDocument' has no attribute 'from_document'
= 7 failed, 547 passed, 96 skipped, 12 deselected, 1 xfailed, 11 warnings in 6.75s =
Failed to get info from http://localhost:1984: LangSmithConnectionError('Connection error caused failure to GET /info in LangSmith API. Please confirm your LANGCHAIN_ENDPOINT. ConnectionError(MaxRetryError(\'HTTPConnectionPool(host=\\\'localhost\\\', port=1984): Max retries exceeded with url: /info (Caused by NameResolutionError("<urllib3.connection.HTTPConnection object at 0x10115a750>: Failed to resolve \\\'localhost\\\' ([Errno 8] nodename nor servname provided, or not known)"))\'))\nContent-Length: None\nAPI Key: 12323')</pre>

python313Packages.langchain
<pre>=========================== short test summary info ============================
FAILED tests/unit_tests/callbacks/test_file.py::test_filecallback - AssertionError: assert '\n\n> Entering new FakeChain chain...\n\n> Finished chain.\n' == '\n\n\x1b[1m> Entering new FakeChain chain...\x1b[0m\n\n\x1b[1m> Finished chain.\x1b[0m\n'

  - > Entering new FakeChain chain...
  ? ----                                 ----
  + > Entering new FakeChain chain...

  - > Finished chain.
  ? ----                 ----
  + > Finished chain.
FAILED tests/unit_tests/indexes/test_hashed_document.py::test_hashed_document_hashing - NotImplementedError: _HashedDocument is an internal abstraction that was deprecated in  langchain-core 0.3.63. This abstraction is marked as private and  should not have been used directly. If you are seeing this error, please  update your code appropriately.
FAILED tests/unit_tests/indexes/test_hashed_document.py::test_hashing_with_missing_content - NotImplementedError: _HashedDocument is an internal abstraction that was deprecated in  langchain-core 0.3.63. This abstraction is marked as private and  should not have been used directly. If you are seeing this error, please  update your code appropriately.
FAILED tests/unit_tests/indexes/test_hashed_document.py::test_uid_auto_assigned_to_hash - NotImplementedError: _HashedDocument is an internal abstraction that was deprecated in  langchain-core 0.3.63. This abstraction is marked as private and  should not have been used directly. If you are seeing this error, please  update your code appropriately.
FAILED tests/unit_tests/indexes/test_hashed_document.py::test_to_document - NotImplementedError: _HashedDocument is an internal abstraction that was deprecated in  langchain-core 0.3.63. This abstraction is marked as private and  should not have been used directly. If you are seeing this error, please  update your code appropriately.
FAILED tests/unit_tests/indexes/test_hashed_document.py::test_from_document - AttributeError: type object '_HashedDocument' has no attribute 'from_document'
FAILED tests/unit_tests/indexes/test_indexing.py::test_indexing_custom_batch_size - AttributeError: type object '_HashedDocument' has no attribute 'from_document'
= 7 failed, 547 passed, 96 skipped, 12 deselected, 1 xfailed, 11 warnings in 6.63s =
Failed to get info from http://localhost:1984: LangSmithConnectionError('Connection error caused failure to GET /info in LangSmith API. Please confirm your LANGCHAIN_ENDPOINT. ConnectionError(MaxRetryError(\'HTTPConnectionPool(host=\\\'localhost\\\', port=1984): Max retries exceeded with url: /info (Caused by NameResolutionError("<urllib3.connection.HTTPConnection object at 0x121bbb950>: Failed to resolve \\\'localhost\\\' ([Errno 8] nodename nor servname provided, or not known)"))\'))\nContent-Length: None\nAPI Key: 12323')</pre>
