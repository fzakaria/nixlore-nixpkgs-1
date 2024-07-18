From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.makefun: 1.15.2 -> 1.15.4
Date: Thu, 18 Jul 2024 14:53:29 +0000
Message-ID: <326545.c2236784050@nixpkgs.nixlore.dev>
In-Reply-To: <326545@nixpkgs.nixlore.dev>
References: <326545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326545#issuecomment-2236784050
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 326545` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  82 packages marked as broken and skipped:

- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.llama-index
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
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.llama-index-vector-stores-chroma.dist
- python311Packages.llama-index-vector-stores-google
- python311Packages.llama-index-vector-stores-google.dist
- python311Packages.llama-index-vector-stores-postgres
- python311Packages.llama-index-vector-stores-postgres.dist
- python311Packages.llama-index-vector-stores-qdrant
- python311Packages.llama-index-vector-stores-qdrant.dist
- python311Packages.llama-index.dist
- python311Packages.llama-parse
- python311Packages.llama-parse.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.spacy
- python311Packages.spacy-lookups-data
- python311Packages.spacy-lookups-data.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.spacy.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.textnets
- python311Packages.textnets.dist

  6 packages failed to build:

- emborg (python312Packages.emborg)
- emborg.dist (python312Packages.emborg.dist)
- python311Packages.emborg
- python311Packages.emborg.dist
- python312Packages.pytest-harvest
- python312Packages.pytest-harvest.dist

  60 packages built:

- gen-oath-safe
- home-assistant-component-tests.sia
- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.cloudpathlib
- python311Packages.cloudpathlib.dist
- python311Packages.decopatch
- python311Packages.decopatch.dist
- python311Packages.funsor
- python311Packages.funsor.dist
- python311Packages.makefun
- python311Packages.makefun.dist
- python311Packages.numpyro
- python311Packages.numpyro.dist
- python311Packages.parametrize-from-file
- python311Packages.parametrize-from-file.dist
- python311Packages.pins
- python311Packages.pins.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pysiaalarm
- python311Packages.pysiaalarm.dist
- python311Packages.pytest-cases
- python311Packages.pytest-cases.dist
- python311Packages.pytest-harvest
- python311Packages.pytest-harvest.dist
- python311Packages.quantiphy
- python311Packages.quantiphy.dist
- python311Packages.weasel
- python311Packages.weasel.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.cloudpathlib
- python312Packages.cloudpathlib.dist
- python312Packages.decopatch
- python312Packages.decopatch.dist
- python312Packages.funsor
- python312Packages.funsor.dist
- python312Packages.makefun
- python312Packages.makefun.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.parametrize-from-file
- python312Packages.parametrize-from-file.dist
- python312Packages.pins
- python312Packages.pins.dist
- python312Packages.pysiaalarm
- python312Packages.pysiaalarm.dist
- python312Packages.pytest-cases
- python312Packages.pytest-cases.dist
- python312Packages.quantiphy
- python312Packages.quantiphy.dist
- python312Packages.weasel
- python312Packages.weasel.dist
- yubikey-manager
- yubikey-manager-qt
- yubikey-manager.dist
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache
