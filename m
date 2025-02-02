From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mpi4py: 4.0.1 -> 4.0.2
Date: Sun, 02 Feb 2025 15:59:19 +0000
Message-ID: <378846.c2629451725@nixpkgs.nixlore.dev>
In-Reply-To: <378846@nixpkgs.nixlore.dev>
References: <378846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378846#issuecomment-2629451725
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 378846`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.hoomd-blue
- python313Packages.hoomd-blue

  :x: 9 packages failed to build:

- neuron-full (python312Packages.neuronpy)
- python312Packages.nifty8
- python312Packages.nifty8.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist

  :white_check_mark: 26 packages built:

- neuron-mpi
- paraview
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.dask-mpi
- python312Packages.dask-mpi.dist
- python312Packages.fenics
- python312Packages.fenics.dist
- python312Packages.h5py-mpi
- python312Packages.h5py-mpi.dist
- python312Packages.meep
- python312Packages.mpi4py
- python312Packages.mpi4py.dist
- python312Packages.sirius
- python312Packages.sirius.dev
- python313Packages.dask-mpi
- python313Packages.dask-mpi.dist
- python313Packages.fenics
- python313Packages.fenics.dist
- python313Packages.h5py-mpi
- python313Packages.h5py-mpi.dist
- python313Packages.meep
- python313Packages.mpi4py
- python313Packages.mpi4py.dist
- python313Packages.sirius
- python313Packages.sirius.dev

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- neuron-full (python312Packages.neuronpy)
- python312Packages.nifty8
- python312Packages.nifty8.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist

  :white_check_mark: 22 packages built:

- neuron-mpi
- paraview
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.dask-mpi
- python312Packages.dask-mpi.dist
- python312Packages.fenics
- python312Packages.fenics.dist
- python312Packages.h5py-mpi
- python312Packages.h5py-mpi.dist
- python312Packages.meep
- python312Packages.mpi4py
- python312Packages.mpi4py.dist
- python313Packages.dask-mpi
- python313Packages.dask-mpi.dist
- python313Packages.fenics
- python313Packages.fenics.dist
- python313Packages.h5py-mpi
- python313Packages.h5py-mpi.dist
- python313Packages.meep
- python313Packages.mpi4py
- python313Packages.mpi4py.dist

---
### `x86_64-darwin`

  :x: 5 packages failed to build:

- neuron-full (python312Packages.neuronpy)
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist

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

  :x: 9 packages failed to build:

- neuron-full (python312Packages.neuronpy)
- python312Packages.nifty8
- python312Packages.nifty8.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist

  :white_check_mark: 19 packages built:

- neuron-mpi
- python312Packages.baselines
- python312Packages.baselines.dist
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
