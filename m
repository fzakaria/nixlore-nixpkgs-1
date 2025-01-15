From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.google-api-python-client: 2.147.0 -> 2.158.0
Date: Wed, 15 Jan 2025 02:46:45 +0000
Message-ID: <369922.c2591525189@nixpkgs.nixlore.dev>
In-Reply-To: <369922@nixpkgs.nixlore.dev>
References: <369922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369922#issuecomment-2591525189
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

  :x: 5 packages failed to build:

- python312Packages.langchain-aws <https://gist.github.com/natsukium/e1a184efcee0fe8999b130772fa7d3bc>
- python313Packages.instructor <https://gist.github.com/natsukium/4423566085850557e63373a7159afa09>
- python313Packages.langsmith
- python313Packages.oauthenticator
- python313Packages.open-interpreter

  :white_check_mark: 82 packages built:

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
- open-webui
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
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-vector-stores-google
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

- python312Packages.langchain-aws <https://gist.github.com/natsukium/b39c66b7884c4df72cb4bba333da06d5>
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-vector-stores-google
- python313Packages.instructor <https://gist.github.com/natsukium/a3c8e812f5c945d8d0f3de2e0482e100>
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

- fava <https://gist.github.com/natsukium/51db69b01144520410437fd9214f355f>
- open-webui
- python312Packages.google-photos-library-api <https://gist.github.com/natsukium/349914f588a601500bdd8f58e630815b>
- python312Packages.langchain-aws <https://gist.github.com/natsukium/7530920998231494be1d46f4c57002b8>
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
- python313Packages.google-photos-library-api <https://gist.github.com/natsukium/473afac759a2bb330a59fb4aad8679a0>
- python313Packages.instructor <https://gist.github.com/natsukium/e5fdaf0835acc28265e44615bd765e16>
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

- fava <https://gist.github.com/natsukium/a5f9dacd2c73a413692823e4ac0830de>
- open-webui
- python312Packages.google-photos-library-api <https://gist.github.com/natsukium/bf4c6fd24d56d03e78419b62848834c0>
- python312Packages.langchain-aws <https://gist.github.com/natsukium/2d9b31c1b4bc7948f6236aebb3cf8038>
- python313Packages.google-photos-library-api <https://gist.github.com/natsukium/1f38092f028924907374078b5f8fa146>
- python313Packages.instructor <https://gist.github.com/natsukium/b84838f3dc69e747ac2b7a7a4d859837>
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
