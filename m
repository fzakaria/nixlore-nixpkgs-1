From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.types-setuptools: 69.1.0.20240217 -> 69.1.0.20240223
Date: Sat, 24 Feb 2024 11:25:27 +0000
Message-ID: <290839.c1962333000@nixpkgs.nixlore.dev>
In-Reply-To: <290839@nixpkgs.nixlore.dev>
References: <290839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290839#issuecomment-1962333000
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 290839` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages failed to build:

- coconut (python311Packages.coconut)
- coconut.dist (python311Packages.coconut.dist)
- prospector
- prospector.dist
- python312Packages.algebraic-data-types
- python312Packages.algebraic-data-types.dist
- python312Packages.brotli-asgi
- python312Packages.brotli-asgi.dist
- python312Packages.lxml-stubs
- python312Packages.lxml-stubs.dist
- python312Packages.mypy
- python312Packages.mypy.dist
- python312Packages.pytest-mypy
- python312Packages.pytest-mypy-plugins
- python312Packages.pytest-mypy-plugins.dist
- python312Packages.pytest-mypy.dist
- python312Packages.voluptuous-stubs
- python312Packages.voluptuous-stubs.dist

  157 packages built:

- activitywatch
- aw-watcher-afk
- aw-watcher-afk.dist
- beautysh (python311Packages.beautysh)
- beautysh.dist (python311Packages.beautysh.dist)
- bitwarden-menu
- bitwarden-menu.dist
- buku
- buku.dist
- checkov
- checkov.dist
- cmake-format
- cmake-format.dist
- conan
- conan.dist
- cve-bin-tool
- cve-bin-tool.dist
- cwltool
- cwltool.dist
- cyclonedx-python
- cyclonedx-python.dist
- emacsPackages.python-isort
- etesync-dav
- etesync-dav.dist
- flitter
- gup
- isort (python311Packages.isort)
- isort.dist (python311Packages.isort.dist)
- keepmenu
- keepmenu.dist
- mypy (python311Packages.mypy)
- mypy.dist (python311Packages.mypy.dist)
- nbqa
- nbqa.dist
- pip-audit
- pip-audit.dist
- pokete
- pylint (python311Packages.pylint)
- pylint.dist (python311Packages.pylint.dist)
- python311Packages.aiogithubapi
- python311Packages.aiogithubapi.dist
- python311Packages.algebraic-data-types
- python311Packages.algebraic-data-types.dist
- python311Packages.avro-python3
- python311Packages.avro-python3.dist
- python311Packages.betterproto
- python311Packages.betterproto.dist
- python311Packages.brotli-asgi
- python311Packages.brotli-asgi.dist
- python311Packages.cyclonedx-python-lib
- python311Packages.cyclonedx-python-lib.dist
- python311Packages.diff-cover
- python311Packages.diff-cover.dist
- python311Packages.django-stubs
- python311Packages.django-stubs.dist
- python311Packages.djangorestframework-stubs
- python311Packages.djangorestframework-stubs.dist
- python311Packages.dragonfly
- python311Packages.dragonfly.dist
- python311Packages.fastapi-sso
- python311Packages.fastapi-sso.dist
- python311Packages.flake8-import-order
- python311Packages.flake8-import-order.dist
- python311Packages.lxml-stubs
- python311Packages.lxml-stubs.dist
- python311Packages.mdformat-beautysh
- python311Packages.mdformat-beautysh.dist
- python311Packages.mypy-boto3-builder
- python311Packages.mypy-boto3-builder.dist
- python311Packages.pipdeptree
- python311Packages.pipdeptree.dist
- python311Packages.pylama
- python311Packages.pylama.dist
- python311Packages.pylint-celery
- python311Packages.pylint-celery.dist
- python311Packages.pylint-django
- python311Packages.pylint-django.dist
- python311Packages.pylint-flask
- python311Packages.pylint-flask.dist
- python311Packages.pylint-plugin-utils
- python311Packages.pylint-plugin-utils.dist
- python311Packages.pyls-flake8
- python311Packages.pyls-flake8.dist
- python311Packages.pyls-isort
- python311Packages.pyls-isort.dist
- python311Packages.pyls-memestra
- python311Packages.pyls-memestra.dist
- python311Packages.pyls-spyder
- python311Packages.pyls-spyder.dist
- python311Packages.pylsp-mypy
- python311Packages.pylsp-mypy.dist
- python311Packages.pylsp-rope
- python311Packages.pylsp-rope.dist
- python311Packages.pyngo
- python311Packages.pyngo.dist
- python311Packages.pynput
- python311Packages.pynput.dist
- python311Packages.pytest-isort
- python311Packages.pytest-isort.dist
- python311Packages.pytest-mypy
- python311Packages.pytest-mypy-plugins
- python311Packages.pytest-mypy-plugins.dist
- python311Packages.pytest-mypy.dist
- python311Packages.pytest-pylint
- python311Packages.pytest-pylint.dist
- python311Packages.python-lsp-black
- python311Packages.python-lsp-black.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.python-lsp-server
- python311Packages.python-lsp-server.dist
- python311Packages.requirements-parser
- python311Packages.requirements-parser.dist
- python311Packages.setuptools-lint
- python311Packages.setuptools-lint.dist
- python311Packages.sigstore
- python311Packages.sigstore-protobuf-specs
- python311Packages.sigstore-protobuf-specs.dist
- python311Packages.sigstore.dist
- spyder (python311Packages.spyder)
- spyder.dist (python311Packages.spyder.dist)
- python311Packages.tabcmd
- python311Packages.tabcmd.dist
- python311Packages.types-setuptools
- python311Packages.types-setuptools.dist
- python311Packages.unstructured-api-tools
- python311Packages.unstructured-api-tools.dist
- python311Packages.voluptuous-stubs
- python311Packages.voluptuous-stubs.dist
- python312Packages.beautysh
- python312Packages.beautysh.dist
- python312Packages.cyclonedx-python-lib
- python312Packages.cyclonedx-python-lib.dist
- python312Packages.mdformat-beautysh
- python312Packages.mdformat-beautysh.dist
- python312Packages.requirements-parser
- python312Packages.requirements-parser.dist
- python312Packages.tabcmd
- python312Packages.tabcmd.dist
- python312Packages.types-setuptools
- python312Packages.types-setuptools.dist
- refurb
- refurb.dist
- remarkable-mouse
- remarkable-mouse.dist
- sqlfluff
- sqlfluff.dist
- streamdeck-ui
- streamdeck-ui.dist
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- thonny
- thonny.dist
- todoman
- todoman.dist
- vimPlugins.vim-isort
