From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mpi4py: fix tests in darwin sandbox
Date: Thu, 17 Apr 2025 13:59:11 +0000
Message-ID: <399454.c2813024425@nixpkgs.nixlore.dev>
In-Reply-To: <399454@nixpkgs.nixlore.dev>
References: <399454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399454#issuecomment-2813024425
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 399454`

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist

  :x: 1 package failed to build:

- neuron-full (python312Packages.neuronpy)

  :white_check_mark: 17 packages built:

- neuron-mpi
- python312Packages.dask-mpi
- python312Packages.dask-mpi.dist
- python312Packages.fenics
- python312Packages.fenics.dist
- python312Packages.h5py-mpi
- python312Packages.h5py-mpi.dist
- python312Packages.mpi4py
- python312Packages.mpi4py.dist
- python313Packages.dask-mpi
- python313Packages.dask-mpi.dist
- python313Packages.fenics
- python313Packages.fenics.dist
- python313Packages.h5py-mpi
- python313Packages.h5py-mpi.dist
- python313Packages.mpi4py
- python313Packages.mpi4py.dist

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- neuron-full (python312Packages.neuronpy)
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist

  :white_check_mark: 21 packages built:

- neuron-mpi
- python312Packages.dask-mpi
- python312Packages.dask-mpi.dist
- python312Packages.fenics
- python312Packages.fenics.dist
- python312Packages.h5py-mpi
- python312Packages.h5py-mpi.dist
- python312Packages.mpi4py
- python312Packages.mpi4py.dist
- python312Packages.nifty8
- python312Packages.nifty8.dist
- python313Packages.dask-mpi
- python313Packages.dask-mpi.dist
- python313Packages.fenics
- python313Packages.fenics.dist
- python313Packages.h5py-mpi
- python313Packages.h5py-mpi.dist
- python313Packages.mpi4py
- python313Packages.mpi4py.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
