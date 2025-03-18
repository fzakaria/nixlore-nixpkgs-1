From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytest-notebook: skip failing tests, modernize
Date: Tue, 18 Mar 2025 16:35:02 +0000
Message-ID: <391008.c2733943703@nixpkgs.nixlore.dev>
In-Reply-To: <391008@nixpkgs.nixlore.dev>
References: <391008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391008#issuecomment-2733943703
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391008`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python312Packages.spsdk
- python312Packages.spsdk.dist
- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist
- python313Packages.spsdk
- python313Packages.spsdk.dist

  :white_check_mark: 2 packages built:

- python312Packages.pytest-notebook
- python312Packages.pytest-notebook.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist

  :white_check_mark: 2 packages built:

- python312Packages.pytest-notebook
- python312Packages.pytest-notebook.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python312Packages.pytest-notebook
- python312Packages.pytest-notebook.dist
- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python312Packages.pytest-notebook
- python312Packages.pytest-notebook.dist
- python312Packages.spsdk
- python312Packages.spsdk.dist
- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist
- python313Packages.spsdk
- python313Packages.spsdk.dist
