From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.constantdict: init at 2025.1.1; python312Packages.codepy: 2019.1 -> 2025.1; python312Packages.loopy: 2024.1 -> 2025.1
Date: Sun, 04 May 2025 10:50:53 +0000
Message-ID: <403091.c2849141317@nixpkgs.nixlore.dev>
In-Reply-To: <403091@nixpkgs.nixlore.dev>
References: <403091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403091#issuecomment-2849141317
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 403091`

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/14820383790

---
### `x86_64-linux` (sandbox = true)

  :x: 17 packages failed to build:

- pocl
- python312Packages.devito
- python312Packages.devito.dist
- python312Packages.loopy
- python312Packages.loopy.dist
- python312Packages.pyopencl
- python312Packages.pyopencl.dist
- python312Packages.reikna
- python312Packages.reikna.dist
- python313Packages.devito
- python313Packages.devito.dist
- python313Packages.loopy
- python313Packages.loopy.dist
- python313Packages.pyopencl
- python313Packages.pyopencl.dist
- python313Packages.reikna
- python313Packages.reikna.dist

  :white_check_mark: 8 packages built:

- python312Packages.codepy
- python312Packages.codepy.dist
- python312Packages.constantdict
- python312Packages.constantdict.dist
- python313Packages.codepy
- python313Packages.codepy.dist
- python313Packages.constantdict
- python313Packages.constantdict.dist

---
### `aarch64-linux` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.devito
- python312Packages.devito.dist
- python313Packages.devito
- python313Packages.devito.dist

  :white_check_mark: 12 packages built:

- python312Packages.codepy
- python312Packages.codepy.dist
- python312Packages.constantdict
- python312Packages.constantdict.dist
- python312Packages.loopy
- python312Packages.loopy.dist
- python313Packages.codepy
- python313Packages.codepy.dist
- python313Packages.constantdict
- python313Packages.constantdict.dist
- python313Packages.loopy
- python313Packages.loopy.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- pocl
- python312Packages.pyopencl
- python312Packages.pyopencl.dist
- python312Packages.reikna
- python312Packages.reikna.dist
- python313Packages.pyopencl
- python313Packages.pyopencl.dist
- python313Packages.reikna
- python313Packages.reikna.dist

  :white_check_mark: 4 packages built:

- python312Packages.constantdict
- python312Packages.constantdict.dist
- python313Packages.constantdict
- python313Packages.constantdict.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.constantdict
- python312Packages.constantdict.dist
- python313Packages.constantdict
- python313Packages.constantdict.dist
