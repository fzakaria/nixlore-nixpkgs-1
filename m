From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 1.5.1 -> 1.8.0
Date: Fri, 08 Dec 2023 17:03:49 +0000
Message-ID: <267104.c1847532808@nixpkgs.nixlore.dev>
In-Reply-To: <267104@nixpkgs.nixlore.dev>
References: <267104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267104#issuecomment-1847532808
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 267104` at 4f32904f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- cwltool
- python310Packages.cwl-upgrader
- python310Packages.cwl-utils
- python310Packages.schema-salad
- python310Packages.unstructured-inference
- python311Packages.cwl-upgrader
- python311Packages.cwl-utils
- python311Packages.schema-salad

  12 packages failed to build:

- python310Packages.djangorestframework-stubs
- python310Packages.lxml-stubs
- python310Packages.pylsp-mypy <https://gist.github.com/natsukium/432d22338d4a17911ecbf45115d1553e>
- python310Packages.pytest-mypy-plugins <https://gist.github.com/natsukium/998524a80b33738dbb7948c36c085ddb>
- python311Packages.djangorestframework-stubs
- python311Packages.lxml-stubs
- python311Packages.pylsp-mypy <https://gist.github.com/natsukium/73360b5ff818794373d7dc0323071743>
- python311Packages.pytest-mypy-plugins <https://gist.github.com/natsukium/dd5c5351799862947fec2571a0f6da7d>
- refurb <https://gist.github.com/natsukium/989a1da6eb32da160d858d6b6604cf3c>
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

  112 packages built successfully:

- activitywatch
- aw-watcher-afk
- bitwarden-menu
- buku
- cmake-format
- cmake-language-server
- coconut (python311Packages.coconut)
- conan
- cve-bin-tool
- flitter
- isort (python311Packages.isort)
- keepmenu
- mypy (python311Packages.mypy)
- nbqa
- pokete
- prospector
- pylint (python311Packages.pylint)
- python310Packages.algebraic-data-types
- python310Packages.avro-python3
- python310Packages.betterproto
- python310Packages.brotli-asgi
- python310Packages.coconut
- python310Packages.diff-cover
- python310Packages.django-stubs
- python310Packages.dragonfly
- python310Packages.fastai
- python310Packages.flake8-import-order
- python310Packages.isort
- python310Packages.jupytext
- python310Packages.mkdocs-jupyter
- python310Packages.mypy
- python310Packages.mypy-boto3-builder
- python310Packages.pipdeptree
- python310Packages.pylama
- python310Packages.pylint
- python310Packages.pylint-celery
- python310Packages.pylint-django
- python310Packages.pylint-flask
- python310Packages.pylint-plugin-utils
- python310Packages.pyls-flake8
- python310Packages.pyls-isort
- python310Packages.pyls-memestra
- python310Packages.pyls-spyder
- python310Packages.pylsp-rope
- python310Packages.pyngo
- python310Packages.pynput
- python310Packages.pytest-isort
- python310Packages.pytest-mypy
- python310Packages.pytest-pylint
- python310Packages.python-lsp-black
- python310Packages.python-lsp-ruff
- python310Packages.python-lsp-server
- python310Packages.setuptools-lint
- python310Packages.sigstore-protobuf-specs
- python310Packages.spacy
- python310Packages.spacy-lookups-data
- python310Packages.spacy-transformers
- python310Packages.spyder
- python310Packages.textacy
- python310Packages.textnets
- python310Packages.unstructured-api-tools
- python310Packages.voluptuous-stubs
- python310Packages.weasel
- python310Packages.zimports
- python311Packages.algebraic-data-types
- python311Packages.avro-python3
- python311Packages.betterproto
- python311Packages.brotli-asgi
- python311Packages.diff-cover
- python311Packages.django-stubs
- python311Packages.dragonfly
- python311Packages.fastai
- python311Packages.flake8-import-order
- python311Packages.jupytext
- python311Packages.mkdocs-jupyter
- python311Packages.mypy-boto3-builder
- python311Packages.pipdeptree
- python311Packages.pylama
- python311Packages.pylint-celery
- python311Packages.pylint-django
- python311Packages.pylint-flask
- python311Packages.pylint-plugin-utils
- python311Packages.pyls-flake8
- python311Packages.pyls-isort
- python311Packages.pyls-memestra
- python311Packages.pyls-spyder
- python311Packages.pylsp-rope
- python311Packages.pyngo
- python311Packages.pynput
- python311Packages.pytest-isort
- python311Packages.pytest-mypy
- python311Packages.pytest-pylint
- python311Packages.python-lsp-black
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-server
- python311Packages.setuptools-lint
- python311Packages.sigstore-protobuf-specs
- python311Packages.spacy
- python311Packages.spacy-lookups-data
- python311Packages.spacy-transformers
- spyder (python311Packages.spyder)
- python311Packages.textacy
- python311Packages.textnets
- python311Packages.unstructured-api-tools
- python311Packages.voluptuous-stubs
- python311Packages.weasel
- remarkable-mouse
- sqlfluff
- streamdeck-ui
- thonny
- todoman
- vimPlugins.vim-isort
