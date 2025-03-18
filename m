From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.nbdime: modernize, skip failing test on darwin
Date: Tue, 18 Mar 2025 17:04:18 +0000
Message-ID: <391012.c2734049267@nixpkgs.nixlore.dev>
In-Reply-To: <391012@nixpkgs.nixlore.dev>
References: <391012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391012#issuecomment-2734049267
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391012`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.pytest-notebook
- python312Packages.pytest-notebook.dist
- python312Packages.spsdk
- python312Packages.spsdk.dist
- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist
- python313Packages.spsdk
- python313Packages.spsdk.dist

  :white_check_mark: 8 packages built:

- python312Packages.jupyterlab-git
- python312Packages.jupyterlab-git.dist
- python312Packages.nbdime
- python312Packages.nbdime.dist
- python313Packages.jupyterlab-git
- python313Packages.jupyterlab-git.dist
- python313Packages.nbdime
- python313Packages.nbdime.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.pytest-notebook
- python312Packages.pytest-notebook.dist
- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist

  :white_check_mark: 8 packages built:

- python312Packages.jupyterlab-git
- python312Packages.jupyterlab-git.dist
- python312Packages.nbdime
- python312Packages.nbdime.dist
- python313Packages.jupyterlab-git
- python313Packages.jupyterlab-git.dist
- python313Packages.nbdime
- python313Packages.nbdime.dist

---
### `x86_64-darwin`

  :x: 8 packages failed to build:

- python312Packages.pytest-notebook
- python312Packages.pytest-notebook.dist
- python313Packages.jupyterlab-git
- python313Packages.jupyterlab-git.dist
- python313Packages.nbdime
- python313Packages.nbdime.dist
- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist

  :white_check_mark: 4 packages built:

- python312Packages.jupyterlab-git
- python312Packages.jupyterlab-git.dist
- python312Packages.nbdime
- python312Packages.nbdime.dist

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- python312Packages.pytest-notebook
- python312Packages.pytest-notebook.dist
- python312Packages.spsdk
- python312Packages.spsdk.dist
- python313Packages.jupyterlab-git
- python313Packages.jupyterlab-git.dist
- python313Packages.nbdime
- python313Packages.nbdime.dist
- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist
- python313Packages.spsdk
- python313Packages.spsdk.dist

  :white_check_mark: 4 packages built:

- python312Packages.jupyterlab-git
- python312Packages.jupyterlab-git.dist
- python312Packages.nbdime
- python312Packages.nbdime.dist
