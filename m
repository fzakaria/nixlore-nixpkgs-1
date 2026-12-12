From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unar: 1.10.8 -> 1.10.8-unstable-2026-12-11, modernize
Date: Sat, 12 Dec 2026 00:44:29 +0000
Message-ID: <601085.c7640373798@nixpkgs.nixlore.dev>
In-Reply-To: <601085@nixpkgs.nixlore.dev>
References: <601085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601085#issuecomment-7640373798
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601085`
Commit: [`e084bfc4013525a73b6aef54ad9d89a81c083275`](https://github.com/NixOS/nixpkgs/commit/e084bfc4013525a73b6aef54ad9d89a81c083275) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e084bfc4013525a73b6aef54ad9d89a81c083275..pull/601085/head))
Merge: [`71485b2469effb174fd37825c9ea80fd94ac62f3`](https://github.com/NixOS/nixpkgs/commit/71485b2469effb174fd37825c9ea80fd94ac62f3)

Triggered by @keenanweaver (37268985)
Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/48898167702/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- portmod
:white_check_mark: 28 packages built:

- bazarr
- bookworm
- crosspatch
- datalad
- datalad-gooey
- fastflix
- patool (python314Packages.patool)
- python313Packages.datalad
- python313Packages.datalad-core
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python313Packages.heudiconv
- python313Packages.patool
- python313Packages.pyunpack
- python313Packages.reusables
- python314Packages.datalad
- python314Packages.datalad-core
- python314Packages.datalad-gooey
- python314Packages.datalad-next
- python314Packages.heudiconv
- python314Packages.pyunpack
- python314Packages.reusables
- unar
- unblob
- unrar-wrapper
- xarchiver
- bottles-unwrapped
- bottles

---
### `aarch64-linux`
:x: 1 package failed to build:

- portmod
:white_check_mark: 26 packages built:

- bazarr
- bookworm
- crosspatch
- fastflix
- patool (python314Packages.patool)
- datalad
- datalad-gooey
- python313Packages.datalad-core
- python313Packages.datalad-next
- python313Packages.datalad
- python313Packages.patool
- python313Packages.datalad-gooey
- python313Packages.pyunpack
- python313Packages.reusables
- python314Packages.datalad-core
- python314Packages.datalad-gooey
- python314Packages.datalad
- python314Packages.datalad-next
- python314Packages.pyunpack
- python314Packages.reusables
- unar
- python313Packages.heudiconv
- unrar-wrapper
- xarchiver
- python314Packages.heudiconv
- unblob

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 8 packages failed to build:

- datalad-gooey
- python313Packages.datalad-core
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python314Packages.datalad-core
- python314Packages.datalad-gooey
- python314Packages.datalad-next
- python314Packages.reusables
:white_check_mark: 15 packages built:

- bazarr
- datalad
- patool (python314Packages.patool)
- python313Packages.datalad
- python313Packages.heudiconv
- python313Packages.patool
- python313Packages.pyunpack
- python313Packages.reusables
- python314Packages.datalad
- python314Packages.heudiconv
- python314Packages.pyunpack
- unar
- unblob
- unrar-wrapper
- xarchiver
