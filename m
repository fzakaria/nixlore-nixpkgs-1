From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.sparse: cleanup & mark as broken on aarch64-linux
Date: Tue, 11 Feb 2025 07:46:30 +0000
Message-ID: <381086.c2650039942@nixpkgs.nixlore.dev>
In-Reply-To: <381086@nixpkgs.nixlore.dev>
References: <381086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381086#issuecomment-2650039942
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 381086`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.clifford
- python312Packages.clifford.dist
- python313Packages.clifford
- python313Packages.clifford.dist

  :x: 16 packages failed to build:

- molbar (python312Packages.molbar)
- molbar.dist (python312Packages.molbar.dist)
- python312Packages.dask-glm
- python312Packages.dask-glm.dist
- python312Packages.dask-ml
- python312Packages.dask-ml.dist
- python312Packages.dscribe
- python312Packages.dscribe.dist
- python313Packages.dask-glm
- python313Packages.dask-glm.dist
- python313Packages.dask-ml
- python313Packages.dask-ml.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.molbar
- python313Packages.molbar.dist

  :white_check_mark: 8 packages built:

- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.sparse
- python312Packages.sparse.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.sparse
- python313Packages.sparse.dist

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.clifford
- python312Packages.clifford.dist
- python313Packages.clifford
- python313Packages.clifford.dist

  :x: 16 packages failed to build:

- molbar (python312Packages.molbar)
- molbar.dist (python312Packages.molbar.dist)
- python312Packages.dask-glm
- python312Packages.dask-glm.dist
- python312Packages.dask-ml
- python312Packages.dask-ml.dist
- python312Packages.dscribe
- python312Packages.dscribe.dist
- python313Packages.dask-glm
- python313Packages.dask-glm.dist
- python313Packages.dask-ml
- python313Packages.dask-ml.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.molbar
- python313Packages.molbar.dist

  :white_check_mark: 4 packages built:

- python312Packages.sparse
- python312Packages.sparse.dist
- python313Packages.sparse
- python313Packages.sparse.dist

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.clifford
- python312Packages.clifford.dist
- python313Packages.clifford
- python313Packages.clifford.dist

  :x: 16 packages failed to build:

- molbar (python312Packages.molbar)
- molbar.dist (python312Packages.molbar.dist)
- python312Packages.dask-glm
- python312Packages.dask-glm.dist
- python312Packages.dask-ml
- python312Packages.dask-ml.dist
- python312Packages.dscribe
- python312Packages.dscribe.dist
- python313Packages.dask-glm
- python313Packages.dask-glm.dist
- python313Packages.dask-ml
- python313Packages.dask-ml.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.molbar
- python313Packages.molbar.dist

  :white_check_mark: 8 packages built:

- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.sparse
- python312Packages.sparse.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.sparse
- python313Packages.sparse.dist
