From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chmlib: Fix build on darwin
Date: Mon, 24 Mar 2025 09:07:16 +0000
Message-ID: <392652.c2747381946@nixpkgs.nixlore.dev>
In-Reply-To: <392652@nixpkgs.nixlore.dev>
References: <392652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392652#issuecomment-2747381946
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 392652`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- recoll (python312Packages.recoll)
- python313Packages.recoll
- recoll-nox

  :white_check_mark: 6 packages built:

- chmlib
- python312Packages.pychm
- python312Packages.pychm.dist
- python313Packages.pychm
- python313Packages.pychm.dist
- uchmviewer

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- recoll (python312Packages.recoll)
- python313Packages.recoll
- recoll-nox

  :white_check_mark: 6 packages built:

- chmlib
- python312Packages.pychm
- python312Packages.pychm.dist
- python313Packages.pychm
- python313Packages.pychm.dist
- uchmviewer
