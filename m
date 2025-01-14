From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.google-api-python-client: 2.147.0 -> 2.158.0
Date: Tue, 14 Jan 2025 12:27:06 +0000
Message-ID: <369922.c2589784314@nixpkgs.nixlore.dev>
In-Reply-To: <369922@nixpkgs.nixlore.dev>
References: <369922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369922#issuecomment-2589784314
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369922`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- dbx
- khoj
- python312Packages.bentoml
- python312Packages.dvc-gdrive
- python312Packages.parsedmarc
- python312Packages.pydrive2
- python313Packages.bentoml
- python313Packages.parsedmarc
- python313Packages.pydrive2
- syncall

  :x: 33 packages failed to build:

- mlflow-server
- open-webui
- pentestgpt
- python312Packages.databricks-sdk
- python312Packages.flyingsquid
- python312Packages.langchain
- python312Packages.langchain-aws
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-chroma
- python312Packages.langchain-community
- python312Packages.langchain-core <https://gist.github.com/natsukium/42df3a8ca5109e5297db961aabd17da6>
- python312Packages.langchain-huggingface
- python312Packages.langchain-mongodb
- python312Packages.langchain-ollama
- python312Packages.langchain-openai
- python312Packages.langchain-standard-tests
- python312Packages.langchain-text-splitters
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.mlflow
- python312Packages.mmcv
- python312Packages.mmengine
- python312Packages.pgmpy <https://gist.github.com/natsukium/d41977b0ebc70567727f7ee5a481ddec>
- python312Packages.sagemaker-mlflow
- python313Packages.flyingsquid
- python313Packages.instructor <https://gist.github.com/natsukium/c85bcc2ac39058e0e06ebcb9767b2956>
- python313Packages.langsmith
- python313Packages.oauthenticator
- python313Packages.open-interpreter
- python313Packages.pgmpy <https://gist.github.com/natsukium/e3c7b373acf4c6983a7481f9e2306313>

  :white_check_mark: 54 packages built:

- anki
- anki.doc
- anki.man
- authentik
- beancount (python312Packages.beancount)
- beanprice
- beanquery (python312Packages.beanquery)
- certbot-full
- fava
- gam
- gcalcli
- gcp-scanner
- git-annex-remote-googledrive
- goobook (python312Packages.goobook)
- gyb
- home-assistant-component-tests.google_generative_ai_conversation
- home-assistant-component-tests.google_mail
- home-assistant-component-tests.google_photos
- home-assistant-component-tests.google_tasks
- ki
- lbdb
- ledger2beancount
- lieer
- mnemosyne
- open-interpreter (python312Packages.open-interpreter)
- parsedmarc
- pgadmin4
- pgadmin4-desktopmode
- prowler
- python312Packages.beancount-docverif
- python312Packages.beancount-plugin-utils
- python312Packages.certbot-dns-google
- python312Packages.drivelib
- python312Packages.gcsa
- python312Packages.google-api-python-client
- python312Packages.google-generativeai
- python312Packages.google-photos-library-api
- python312Packages.instructor
- python312Packages.langsmith
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-vector-stores-google
- python312Packages.oauthenticator
- python313Packages.beancount
- python313Packages.beancount-docverif
- python313Packages.beancount-plugin-utils
- python313Packages.beanquery
- python313Packages.drivelib
- python313Packages.gcsa
- python313Packages.goobook
- python313Packages.google-api-python-client
- python313Packages.google-generativeai
- python313Packages.google-photos-library-api
- shell-gpt

---
### `aarch64-linux`

  :fast_forward: 11 packages marked as broken and skipped:

- dbx
- khoj
- python312Packages.bentoml
- python312Packages.dvc-gdrive
- python312Packages.langchain-chroma
- python312Packages.parsedmarc
- python312Packages.pydrive2
- python313Packages.bentoml
- python313Packages.parsedmarc
- python313Packages.pydrive2
- syncall

  :x: 8 packages failed to build:

- python312Packages.langchain-aws <https://gist.github.com/natsukium/3303eee835d6c79ae5cb0bbe6cf0cbb9>
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-vector-stores-google
- python313Packages.instructor <https://gist.github.com/natsukium/b7dcf459d060ee6b922cc43ab5403015>
- python313Packages.langsmith
- python313Packages.oauthenticator
- python313Packages.open-interpreter

  :white_check_mark: 77 packages built:

- anki
- anki.doc
- anki.man
- authentik
- beancount (python312Packages.beancount)
- beanprice
- beanquery (python312Packages.beanquery)
- certbot-full
- fava
- gam
- gcalcli
- gcp-scanner
- git-annex-remote-googledrive
- goobook (python312Packages.goobook)
- gyb
- home-assistant-component-tests.google_generative_ai_conversation
- home-assistant-component-tests.google_mail
- home-assistant-component-tests.google_photos
- home-assistant-component-tests.google_tasks
- ki
- lbdb
- ledger2beancount
- lieer
- mlflow-server
- mnemosyne
- open-interpreter (python312Packages.open-interpreter)
- parsedmarc
- pentestgpt
- pgadmin4
- pgadmin4-desktopmode
- prowler
- python312Packages.beancount-docverif
- python312Packages.beancount-plugin-utils
- python312Packages.certbot-dns-google
- python312Packages.databricks-sdk
- python312Packages.drivelib
- python312Packages.flyingsquid
- python312Packages.gcsa
- python312Packages.google-api-python-client
- python312Packages.google-generativeai
- python312Packages.google-photos-library-api
- python312Packages.instructor
- python312Packages.langchain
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
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langsmith
- python312Packages.mlflow
- python312Packages.mmcv
- python312Packages.mmengine
- python312Packages.oauthenticator
- python312Packages.pgmpy
- python312Packages.sagemaker-mlflow
- python313Packages.beancount
- python313Packages.beancount-docverif
- python313Packages.beancount-plugin-utils
- python313Packages.beanquery
- python313Packages.drivelib
- python313Packages.flyingsquid
- python313Packages.gcsa
- python313Packages.goobook
- python313Packages.google-api-python-client
- python313Packages.google-generativeai
- python313Packages.google-photos-library-api
- python313Packages.pgmpy
- shell-gpt

---
### `x86_64-darwin`

  :fast_forward: 22 packages marked as broken and skipped:

- anki
- anki.doc
- anki.man
- dbx
- khoj
- ki
- mnemosyne
- open-interpreter
- python312Packages.bentoml
- python312Packages.dvc-gdrive
- python312Packages.mmcv
- python312Packages.mmengine
- python312Packages.oauthenticator
- python312Packages.open-interpreter
- python312Packages.parsedmarc
- python312Packages.pydrive2
- python313Packages.bentoml
- python313Packages.oauthenticator
- python313Packages.open-interpreter
- python313Packages.parsedmarc
- python313Packages.pydrive2
- syncall

  :x: 18 packages failed to build:

- fava <https://gist.github.com/natsukium/ba2e3d1ee377989478dc772fb8c1caa5>
- open-webui
- python312Packages.google-photos-library-api <https://gist.github.com/natsukium/1cdde34b530af5343701a82820fcba64>
- python312Packages.langchain-aws <https://gist.github.com/natsukium/ff38958f0d56b14fe20ded92a324ec42>
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-vector-stores-google
- python313Packages.beancount
- python313Packages.beancount-docverif
- python313Packages.beancount-plugin-utils
- python313Packages.beanquery
- python313Packages.drivelib
- python313Packages.flyingsquid
- python313Packages.gcsa
- python313Packages.google-photos-library-api <https://gist.github.com/natsukium/0cd2d6e8443759d25444c61edbb11c5c>
- python313Packages.instructor <https://gist.github.com/natsukium/237eeaa06c7f8062cf377ee801e12e0d>
- python313Packages.langsmith
- python313Packages.pgmpy

  :white_check_mark: 53 packages built:

- beancount (python312Packages.beancount)
- beanprice
- beanquery (python312Packages.beanquery)
- certbot-full
- gam
- gcalcli
- gcp-scanner
- git-annex-remote-googledrive
- goobook (python312Packages.goobook)
- gyb
- lbdb
- ledger2beancount
- lieer
- mlflow-server
- parsedmarc
- pentestgpt
- pgadmin4
- pgadmin4-desktopmode
- prowler
- python312Packages.beancount-docverif
- python312Packages.beancount-plugin-utils
- python312Packages.certbot-dns-google
- python312Packages.databricks-sdk
- python312Packages.drivelib
- python312Packages.flyingsquid
- python312Packages.gcsa
- python312Packages.google-api-python-client
- python312Packages.google-generativeai
- python312Packages.instructor
- python312Packages.langchain
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-chroma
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
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langsmith
- python312Packages.mlflow
- python312Packages.pgmpy
- python312Packages.sagemaker-mlflow
- python313Packages.goobook
- python313Packages.google-api-python-client
- python313Packages.google-generativeai
- shell-gpt

---
### `aarch64-darwin`

  :fast_forward: 25 packages marked as broken and skipped:

- anki
- anki.doc
- anki.man
- dbx
- khoj
- ki
- mnemosyne
- open-interpreter
- python312Packages.bentoml
- python312Packages.dvc-gdrive
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-vector-stores-google
- python312Packages.mmcv
- python312Packages.mmengine
- python312Packages.oauthenticator
- python312Packages.open-interpreter
- python312Packages.parsedmarc
- python312Packages.pydrive2
- python313Packages.bentoml
- python313Packages.oauthenticator
- python313Packages.open-interpreter
- python313Packages.parsedmarc
- python313Packages.pydrive2
- syncall

  :x: 7 packages failed to build:

- fava <https://gist.github.com/natsukium/8e9e19fd28011859702a58560bc832bf>
- open-webui
- python312Packages.google-photos-library-api <https://gist.github.com/natsukium/36dea4cf0602c35d7919957a7118df72>
- python312Packages.langchain-aws <https://gist.github.com/natsukium/a335d9123313c6b49fe24032ea3d47c3>
- python313Packages.google-photos-library-api <https://gist.github.com/natsukium/58582e76f2efe02dbf1e4f705c132c67>
- python313Packages.instructor <https://gist.github.com/natsukium/ed18a3a90437101db11f86661beb5090>
- python313Packages.langsmith

  :white_check_mark: 61 packages built:

- beancount (python312Packages.beancount)
- beanprice
- beanquery (python312Packages.beanquery)
- certbot-full
- gam
- gcalcli
- gcp-scanner
- git-annex-remote-googledrive
- goobook (python312Packages.goobook)
- gyb
- lbdb
- ledger2beancount
- lieer
- mlflow-server
- parsedmarc
- pentestgpt
- pgadmin4
- pgadmin4-desktopmode
- prowler
- python312Packages.beancount-docverif
- python312Packages.beancount-plugin-utils
- python312Packages.certbot-dns-google
- python312Packages.databricks-sdk
- python312Packages.drivelib
- python312Packages.flyingsquid
- python312Packages.gcsa
- python312Packages.google-api-python-client
- python312Packages.google-generativeai
- python312Packages.instructor
- python312Packages.langchain
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-chroma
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
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langsmith
- python312Packages.mlflow
- python312Packages.pgmpy
- python312Packages.sagemaker-mlflow
- python313Packages.beancount
- python313Packages.beancount-docverif
- python313Packages.beancount-plugin-utils
- python313Packages.beanquery
- python313Packages.drivelib
- python313Packages.flyingsquid
- python313Packages.gcsa
- python313Packages.goobook
- python313Packages.google-api-python-client
- python313Packages.google-generativeai
- python313Packages.pgmpy
- shell-gpt
