From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] python311Packages.{python-lsp-black,pylint}: fix build
Date: Sat, 16 Mar 2024 17:54:09 +0000
Message-ID: <296433.c2002063740@nixpkgs.nixlore.dev>
In-Reply-To: <296433@nixpkgs.nixlore.dev>
References: <296433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296433#issuecomment-2002063740
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 296433` run on `x86_64-linux`

  31 packages failed to build: all already failing before this pr

- activitywatch
- cmake-language-server
- cmake-language-server.dist
- conan
- conan.dist
- nbqa
- nbqa.dist
- prospector
- prospector.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python312Packages.fastapi-sso
- python312Packages.fastapi-sso.dist
- python312Packages.pipdeptree
- python312Packages.pipdeptree.dist
- python312Packages.pylint-celery
- python312Packages.pylint-celery.dist
- python312Packages.pylint-flask
- python312Packages.pylint-flask.dist
- python312Packages.pylint-plugin-utils
- python312Packages.pylint-plugin-utils.dist
- python312Packages.pytest-pylint
- python312Packages.pytest-pylint.dist
- python312Packages.setuptools-lint
- python312Packages.setuptools-lint.dist
- sqlfluff
- sqlfluff.dist
- streamdeck-ui
- streamdeck-ui.dist
- thonny
- thonny.dist

  61 packages built:

- aw-watcher-afk
- aw-watcher-afk.dist
- bitwarden-menu
- bitwarden-menu.dist
- buku
- buku.dist
- cmake-format
- cmake-format.dist
- flitter
- gup
- keepmenu
- keepmenu.dist
- pokete
- pylint (python311Packages.pylint)
- pylint.dist (python311Packages.pylint.dist)
- python311Packages.diff-cover
- python311Packages.diff-cover.dist
- python311Packages.dragonfly
- python311Packages.dragonfly.dist
- python311Packages.fastapi-sso
- python311Packages.fastapi-sso.dist
- python311Packages.pipdeptree
- python311Packages.pipdeptree.dist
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
- python311Packages.pynput
- python311Packages.pynput.dist
- python311Packages.pytest-pylint
- python311Packages.pytest-pylint.dist
- python311Packages.python-lsp-black
- python311Packages.python-lsp-black.dist
- python311Packages.python-lsp-server
- python311Packages.python-lsp-server.dist
- python311Packages.setuptools-lint
- python311Packages.setuptools-lint.dist
- spyder (python311Packages.spyder)
- spyder.dist (python311Packages.spyder.dist)
- python312Packages.diff-cover
- python312Packages.diff-cover.dist
- python312Packages.pylint
- python312Packages.pylint.dist
- remarkable-mouse
- remarkable-mouse.dist

Result of `nixpkgs-review pr 296433` run on `x86_64-darwin`

  18 packages marked as broken and skipped:

- aw-watcher-afk
- aw-watcher-afk.dist
- bitwarden-menu
- bitwarden-menu.dist
- flitter
- pokete
- python311Packages.dragonfly
- python311Packages.dragonfly.dist
- python311Packages.pynput
- python311Packages.pynput.dist
- python312Packages.dragonfly
- python312Packages.dragonfly.dist
- python312Packages.pynput
- python312Packages.pynput.dist
- remarkable-mouse
- remarkable-mouse.dist
- streamdeck-ui
- streamdeck-ui.dist

  10 packages failed to build: all already failing before this pr

- cmake-language-server
- cmake-language-server.dist
- nbqa
- nbqa.dist
- prospector
- prospector.dist
- python311Packages.pyls-memestra
- python311Packages.pyls-memestra.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist

  63 packages built:

- buku
- buku.dist
- cmake-format
- cmake-format.dist
- conan
- conan.dist
- gup
- pylint (python311Packages.pylint)
- pylint.dist (python311Packages.pylint.dist)
- python311Packages.diff-cover
- python311Packages.diff-cover.dist
- python311Packages.fastapi-sso
- python311Packages.fastapi-sso.dist
- python311Packages.pipdeptree
- python311Packages.pipdeptree.dist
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
- python311Packages.pyls-spyder
- python311Packages.pyls-spyder.dist
- python311Packages.pylsp-mypy
- python311Packages.pylsp-mypy.dist
- python311Packages.pylsp-rope
- python311Packages.pylsp-rope.dist
- python311Packages.pytest-pylint
- python311Packages.pytest-pylint.dist
- python311Packages.python-lsp-black
- python311Packages.python-lsp-black.dist
- python311Packages.python-lsp-server
- python311Packages.python-lsp-server.dist
- python311Packages.setuptools-lint
- python311Packages.setuptools-lint.dist
- python312Packages.diff-cover
- python312Packages.diff-cover.dist
- python312Packages.fastapi-sso
- python312Packages.fastapi-sso.dist
- python312Packages.pipdeptree
- python312Packages.pipdeptree.dist
- python312Packages.pylint
- python312Packages.pylint-celery
- python312Packages.pylint-celery.dist
- python312Packages.pylint-flask
- python312Packages.pylint-flask.dist
- python312Packages.pylint-plugin-utils
- python312Packages.pylint-plugin-utils.dist
- python312Packages.pylint.dist
- python312Packages.pytest-pylint
- python312Packages.pytest-pylint.dist
- python312Packages.setuptools-lint
- python312Packages.setuptools-lint.dist
- sqlfluff
- sqlfluff.dist
- thonny
- thonny.dist

**Summary:** all good, all failing packages have already been failing (according to hydra) before this PR.
