From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.apispec: 6.8.0 -> 6.8.1
Date: Thu, 23 Jan 2025 02:38:59 +0000
Message-ID: <375034.c2608725507@nixpkgs.nixlore.dev>
In-Reply-To: <375034@nixpkgs.nixlore.dev>
References: <375034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375034#issuecomment-2608725507
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375034`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- apache-airflow
- python312Packages.flask-appbuilder
- python313Packages.flask-appbuilder

  :x: 1 package failed to build:

- tribler

  :white_check_mark: 10 packages built:

- localstack (python312Packages.localstack)
- python312Packages.aiohttp-apispec
- python312Packages.apispec
- python312Packages.apispec-webframeworks
- python312Packages.pyipv8
- python313Packages.aiohttp-apispec
- python313Packages.apispec
- python313Packages.apispec-webframeworks
- python313Packages.localstack
- python313Packages.pyipv8

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- apache-airflow
- python312Packages.flask-appbuilder
- python313Packages.flask-appbuilder

  :x: 1 package failed to build:

- tribler

  :white_check_mark: 10 packages built:

- localstack (python312Packages.localstack)
- python312Packages.aiohttp-apispec
- python312Packages.apispec
- python312Packages.apispec-webframeworks
- python312Packages.pyipv8
- python313Packages.aiohttp-apispec
- python313Packages.apispec
- python313Packages.apispec-webframeworks
- python313Packages.localstack
- python313Packages.pyipv8

---
### `x86_64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- apache-airflow
- python312Packages.flask-appbuilder
- python313Packages.flask-appbuilder

  :x: 4 packages failed to build:

- python312Packages.aiohttp-apispec <https://gist.github.com/natsukium/0ea760f771b1e1a84227074042b8695c>
- python312Packages.pyipv8
- python313Packages.aiohttp-apispec <https://gist.github.com/natsukium/8ec1509bf1450fbb521676e6a5867932>
- python313Packages.pyipv8

  :white_check_mark: 6 packages built:

- localstack (python312Packages.localstack)
- python312Packages.apispec
- python312Packages.apispec-webframeworks
- python313Packages.apispec
- python313Packages.apispec-webframeworks
- python313Packages.localstack

---
### `aarch64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- apache-airflow
- python312Packages.flask-appbuilder
- python313Packages.flask-appbuilder

  :x: 4 packages failed to build:

- python312Packages.aiohttp-apispec <https://gist.github.com/natsukium/19af666926cb5886c3703cb4e35ecf5a>
- python312Packages.pyipv8
- python313Packages.aiohttp-apispec <https://gist.github.com/natsukium/c8c9e5e309db82cfabbe68d286b4fdd8>
- python313Packages.pyipv8

  :white_check_mark: 6 packages built:

- localstack (python312Packages.localstack)
- python312Packages.apispec
- python312Packages.apispec-webframeworks
- python313Packages.apispec
- python313Packages.apispec-webframeworks
- python313Packages.localstack
