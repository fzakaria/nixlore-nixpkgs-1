From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnee: fix build
Date: Wed, 01 Jan 2025 12:00:00 +0000
Message-ID: <369812.c2566978053@nixpkgs.nixlore.dev>
In-Reply-To: <369812@nixpkgs.nixlore.dev>
References: <369812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369812#issuecomment-2566978053
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369812`

---
### `x86_64-linux`

  :fast_forward: 80 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
- python312Packages.grep-ast
- python312Packages.grep-ast.dist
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
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.tree-sitter-languages
- python312Packages.tree-sitter-languages.dist
- python313Packages.grep-ast
- python313Packages.grep-ast.dist
- python313Packages.tree-sitter-languages
- python313Packages.tree-sitter-languages.dist
- zeekscript
- zeekscript.dist

  :x: 75 packages failed to build:

- browsr
- browsr.dist
- codecov-cli
- codecov-cli.dist
- dooit
- dooit-extras
- dooit-extras.dist
- dooit.dist
- frogmouth
- frogmouth.dist
- harlequin
- harlequin.dist
- isponsorblocktv
- isponsorblocktv.dist
- memray
- memray.dist
- mutmut
- mutmut.dist
- oterm
- oterm.dist
- python312Packages.lsp-tree-sitter
- python312Packages.lsp-tree-sitter.dist
- python312Packages.manifestoo
- python312Packages.manifestoo.dist
- python312Packages.pytest-textual-snapshot
- python312Packages.pytest-textual-snapshot.dist
- python312Packages.textual
- python312Packages.textual-dev
- python312Packages.textual-dev.dist
- python312Packages.textual-fastdatatable
- python312Packages.textual-fastdatatable.dist
- python312Packages.textual-slider
- python312Packages.textual-slider.dist
- python312Packages.textual-textarea
- python312Packages.textual-textarea.dist
- python312Packages.textual-universal-directorytree
- python312Packages.textual-universal-directorytree.dist
- python312Packages.textual.dist
- python312Packages.tree-sitter
- python312Packages.tree-sitter.dist
- python313Packages.lsp-tree-sitter
- python313Packages.lsp-tree-sitter.dist
- python313Packages.manifestoo
- python313Packages.manifestoo.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.pytest-textual-snapshot
- python313Packages.pytest-textual-snapshot.dist
- python313Packages.textual
- python313Packages.textual-dev
- python313Packages.textual-dev.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.textual-slider
- python313Packages.textual-slider.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.textual-universal-directorytree
- python313Packages.textual-universal-directorytree.dist
- python313Packages.textual.dist
- python313Packages.tree-sitter
- python313Packages.tree-sitter.dist
- rich-cli
- rich-cli.dist
- smassh
- smassh.dist
- streamcontroller
- tftui
- tftui.dist
- toolong
- toolong.dist
- upiano
- upiano.dist
- wsrepl
- wsrepl.dist

  :white_check_mark: 32 packages built:

- alttab
- home-assistant-component-tests.onvif
- lacus
- lacus.dist
- python312Packages.hstspreload
- python312Packages.hstspreload.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.onvif-zeep-async
- python312Packages.onvif-zeep-async.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.tencentcloud-sdk-python
- python312Packages.tencentcloud-sdk-python.dist
- python312Packages.tree-sitter-javascript
- python312Packages.tree-sitter-javascript.dist
- python313Packages.hstspreload
- python313Packages.hstspreload.dist
- python313Packages.onvif-zeep-async
- python313Packages.onvif-zeep-async.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.tencentcloud-sdk-python
- python313Packages.tencentcloud-sdk-python.dist
- python313Packages.tree-sitter-javascript
- python313Packages.tree-sitter-javascript.dist
- tor-browser
- wafw00f
- wafw00f.dist
- xnee
