From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.langchain: fix build - disable some test paths
Date: Tue, 24 Dec 2024 17:27:16 +0000
Message-ID: <367958.c2561306769@nixpkgs.nixlore.dev>
In-Reply-To: <367958@nixpkgs.nixlore.dev>
References: <367958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367958#issuecomment-2561306769
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367958`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- khoj
- khoj.dist

  :x: 6 packages failed to build:

- open-webui
- open-webui.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist

  :white_check_mark: 4 packages built:

- pentestgpt
- pentestgpt.dist
- python312Packages.langchain
- python312Packages.langchain.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- khoj
- khoj.dist

  :x: 4 packages failed to build:

- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist

  :white_check_mark: 4 packages built:

- pentestgpt
- pentestgpt.dist
- python312Packages.langchain
- python312Packages.langchain.dist

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- khoj
- khoj.dist
- open-webui
- open-webui.dist

  :x: 4 packages failed to build:

- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist

  :white_check_mark: 4 packages built:

- pentestgpt
- pentestgpt.dist
- python312Packages.langchain
- python312Packages.langchain.dist

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- khoj
- khoj.dist

  :x: 10 packages failed to build:

- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.langchain
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain.dist
