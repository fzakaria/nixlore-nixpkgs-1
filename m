From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: skip spawn related tests
Date: Thu, 28 Aug 2025 06:05:04 +0000
Message-ID: <422871.r3163286380@nixpkgs.nixlore.dev>
In-Reply-To: <422871@nixpkgs.nixlore.dev>
References: <422871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422871#pullrequestreview-3163286380
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422871`
Commit: `b80fccf9acd5f64c17b91e071355233b26263361`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.hoomd-blue
- python313Packages.hoomd-blue

  :x: 4 packages failed to build:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist

  :white_check_mark: 46 packages built:

- netgen (python313Packages.netgen-mesher)
- neuron-mpi
- paraview
- python312Packages.adios2
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.catalyst
- python312Packages.dask-mpi
- python312Packages.dask-mpi.dist
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
- python312Packages.h5py-mpi
- python312Packages.h5py-mpi.dist
- python312Packages.meep
- python312Packages.mpi-pytest
- python312Packages.mpi-pytest.dist
- python312Packages.mpi4py
- python312Packages.mpi4py.dist
- python312Packages.netgen-mesher
- python312Packages.neuronpy
- python312Packages.nifty8
- python312Packages.nifty8.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python312Packages.sirius
- python312Packages.sirius.dev
- python313Packages.adios2
- python313Packages.catalyst
- python313Packages.dask-mpi
- python313Packages.dask-mpi.dist
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.h5py-mpi
- python313Packages.h5py-mpi.dist
- python313Packages.meep
- python313Packages.mpi-pytest
- python313Packages.mpi-pytest.dist
- python313Packages.mpi4py
- python313Packages.mpi4py.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.sirius
- python313Packages.sirius.dev
- vtk-full

Reviewed-by: kirillrdy <kirillrdy@users.noreply.github.com>
