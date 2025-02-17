From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilinos: remove dangling symlink to fix build
Date: Mon, 17 Feb 2025 01:22:23 +0000
Message-ID: <382649.c2661752343@nixpkgs.nixlore.dev>
In-Reply-To: <382649@nixpkgs.nixlore.dev>
References: <382649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382649#issuecomment-2661752343
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 382649`

Logs: https://github.com/petrzjunior/nixpkgs-review-gha/actions/runs/13359703506

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- trilinos
- trilinos-mpi
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

  :white_check_mark: 2 packages built:

- trilinos
- trilinos-mpi

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

  :x: 2 packages failed to build:

- trilinos
- trilinos-mpi

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

  :x: 2 packages failed to build:

- trilinos
- trilinos-mpi
