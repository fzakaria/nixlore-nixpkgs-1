From: "Net-Mist" <Net-Mist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.uncertainties: fix build by moving from nose to pynose
Date: Fri, 01 Mar 2024 11:49:26 +0000
Message-ID: <292535.c1973047349@nixpkgs.nixlore.dev>
In-Reply-To: <292535@nixpkgs.nixlore.dev>
References: <292535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292535#issuecomment-1973047349
X-GitHub-Login: Net-Mist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 292535` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python311Packages.stravalib
- python311Packages.stravalib.dist
- python312Packages.aiogithubapi
- python312Packages.aiogithubapi.dist
- python312Packages.sigstore
- python312Packages.sigstore.dist
- python312Packages.stravalib
- python312Packages.stravalib.dist

  26 packages failed to build:

- cmake-language-server
- cmake-language-server.dist
- napari (python311Packages.napari)
- napari.dist (python311Packages.napari.dist)
- prospector
- prospector.dist
- python311Packages.pint-pandas
- python311Packages.pint-pandas.dist
- python312Packages.avro-python3
- python312Packages.avro-python3.dist
- python312Packages.betterproto
- python312Packages.betterproto.dist
- python312Packages.flake8-import-order
- python312Packages.flake8-import-order.dist
- python312Packages.isort
- python312Packages.isort.dist
- python312Packages.mypy-boto3-builder
- python312Packages.mypy-boto3-builder.dist
- python312Packages.pint-pandas
- python312Packages.pint-pandas.dist
- python312Packages.pylama
- python312Packages.pylama.dist
- python312Packages.pytest-isort
- python312Packages.pytest-isort.dist
- python312Packages.sigstore-protobuf-specs
- python312Packages.sigstore-protobuf-specs.dist

  154 packages built:

- activitywatch
- aw-watcher-afk
- aw-watcher-afk.dist
- bitwarden-menu
- bitwarden-menu.dist
- buku
- buku.dist
- cmake-format
- cmake-format.dist
- conan
- conan.dist
- cve-bin-tool
- cve-bin-tool.dist
- datasette (python311Packages.datasette)
- datasette.dist (python311Packages.datasette.dist)
- emacsPackages.python-isort
- flitter
- gup
- home-assistant-component-tests.comelit
- home-assistant-component-tests.weatherflow
- isort (python311Packages.isort)
- isort.dist (python311Packages.isort.dist)
- keepmenu
- keepmenu.dist
- nbqa
- nbqa.dist
- pokete
- pylint (python311Packages.pylint)
- pylint.dist (python311Packages.pylint.dist)
- python311Packages.aiocomelit
- python311Packages.aiocomelit.dist
- python311Packages.aiogithubapi
- python311Packages.aiogithubapi.dist
- python311Packages.atomman
- python311Packages.atomman.dist
- python311Packages.avro-python3
- python311Packages.avro-python3.dist
- python311Packages.betterproto
- python311Packages.betterproto.dist
- python311Packages.cf-xarray
- python311Packages.cf-xarray.dist
- python311Packages.datasette-publish-fly
- python311Packages.datasette-publish-fly.dist
- python311Packages.datasette-template-sql
- python311Packages.datasette-template-sql.dist
- python311Packages.diff-cover
- python311Packages.diff-cover.dist
- python311Packages.dragonfly
- python311Packages.dragonfly.dist
- python311Packages.fastapi-sso
- python311Packages.fastapi-sso.dist
- python311Packages.flake8-import-order
- python311Packages.flake8-import-order.dist
- python311Packages.lmfit
- python311Packages.lmfit.dist
- python311Packages.mypy-boto3-builder
- python311Packages.mypy-boto3-builder.dist
- python311Packages.pint
- python311Packages.pint.dist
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
- python311Packages.pymatgen
- python311Packages.pymatgen.dist
- python311Packages.pynput
- python311Packages.pynput.dist
- python311Packages.pytest-isort
- python311Packages.pytest-isort.dist
- python311Packages.pytest-pylint
- python311Packages.pytest-pylint.dist
- python311Packages.python-lsp-black
- python311Packages.python-lsp-black.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.python-lsp-server
- python311Packages.python-lsp-server.dist
- python311Packages.pyweatherflowudp
- python311Packages.pyweatherflowudp.dist
- python311Packages.qcelemental
- python311Packages.qcelemental.dist
- python311Packages.qcengine
- python311Packages.qcengine.dist
- python311Packages.qcodes
- python311Packages.qcodes-contrib-drivers
- python311Packages.qcodes-contrib-drivers.dist
- python311Packages.qcodes.dist
- python311Packages.setuptools-lint
- python311Packages.setuptools-lint.dist
- python311Packages.sigstore
- python311Packages.sigstore-protobuf-specs
- python311Packages.sigstore-protobuf-specs.dist
- python311Packages.sigstore.dist
- python311Packages.simple-dftd3
- python311Packages.simple-dftd3.dist
- spyder (python311Packages.spyder)
- spyder.dist (python311Packages.spyder.dist)
- python311Packages.sumo
- python311Packages.sumo.dist
- python311Packages.uncertainties
- python311Packages.uncertainties.dist
- python311Packages.vulture
- python311Packages.vulture.dist
- python312Packages.aiocomelit
- python312Packages.aiocomelit.dist
- python312Packages.datasette
- python312Packages.datasette-publish-fly
- python312Packages.datasette-publish-fly.dist
- python312Packages.datasette-template-sql
- python312Packages.datasette-template-sql.dist
- python312Packages.datasette.dist
- python312Packages.pint
- python312Packages.pint.dist
- python312Packages.pyweatherflowudp
- python312Packages.pyweatherflowudp.dist
- python312Packages.qcelemental
- python312Packages.qcelemental.dist
- python312Packages.qcengine
- python312Packages.qcengine.dist
- python312Packages.uncertainties
- python312Packages.uncertainties.dist
- python312Packages.vulture
- python312Packages.vulture.dist
- remarkable-mouse
- remarkable-mouse.dist
- sqlfluff
- sqlfluff.dist
- streamdeck-ui
- streamdeck-ui.dist
- thonny
- thonny.dist
- todoman
- todoman.dist
- vimPlugins.vim-isort
