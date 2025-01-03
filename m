From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catboost: tweak, fix build
Date: Fri, 03 Jan 2025 17:26:38 +0000
Message-ID: <370663.c2569576140@nixpkgs.nixlore.dev>
In-Reply-To: <370663@nixpkgs.nixlore.dev>
References: <370663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370663#issuecomment-2569576140
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370663`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.catboost
- python312Packages.catboost.dist
- python312Packages.orange3
- python312Packages.orange3.dist
- python313Packages.catboost
- python313Packages.catboost.dist
- python313Packages.orange3
- python313Packages.orange3.dist

  :white_check_mark: 2 packages built:

- catboost
- catboost.dev

---
### `x86_64-darwin`

  :fast_forward: 10 packages marked as broken and skipped:

- catboost
- catboost.dev
- python312Packages.catboost
- python312Packages.catboost.dist
- python312Packages.orange3
- python312Packages.orange3.dist
- python313Packages.catboost
- python313Packages.catboost.dist
- python313Packages.orange3
- python313Packages.orange3.dist

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.orange3
- python312Packages.orange3.dist
- python313Packages.orange3
- python313Packages.orange3.dist

  :x: 4 packages failed to build:

- python312Packages.catboost
- python312Packages.catboost.dist
- python313Packages.catboost
- python313Packages.catboost.dist

  :white_check_mark: 2 packages built:

- catboost
- catboost.dev
