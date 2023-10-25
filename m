From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.0.292 -> 0.1.3
Date: Wed, 25 Oct 2023 07:23:48 +0000
Message-ID: <263283.c1778667265@nixpkgs.nixlore.dev>
In-Reply-To: <263283@nixpkgs.nixlore.dev>
References: <263283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263283#issuecomment-1778667265
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pydantic-settings` fails exactly the same way on `master`.

Result of `nixpkgs-review pr 263283` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- nbqa
- nbqa.dist
- python310Packages.pydantic-settings
- python310Packages.pydantic-settings.dist
- python311Packages.pydantic-settings
- python311Packages.pydantic-settings.dist

  12 packages built:

- emacsPackages.lsp-bridge
- python310Packages.pytest-examples
- python310Packages.pytest-examples.dist
- python310Packages.python-lsp-ruff
- python310Packages.python-lsp-ruff.dist
- python311Packages.pytest-examples
- python311Packages.pytest-examples.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- ruff
- ruff-lsp
- ruff-lsp.dist
