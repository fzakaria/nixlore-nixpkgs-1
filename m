From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.distributed: 2024.4.2 -> 2024.5.0
Date: Mon, 13 May 2024 13:37:01 +0000
Message-ID: <310551.c2107602644@nixpkgs.nixlore.dev>
In-Reply-To: <310551@nixpkgs.nixlore.dev>
References: <310551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310551#issuecomment-2107602644
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 310551` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- ome_zarr
- ome_zarr.dist
- python311Packages.dask-jobqueue
- python311Packages.dask-jobqueue.dist
- python311Packages.dask-yarn
- python311Packages.dask-yarn.dist
- python311Packages.ome-zarr
- python311Packages.ome-zarr.dist
- python311Packages.streamz
- python311Packages.streamz.dist
- python311Packages.tsfresh
- python311Packages.tsfresh.dist
- python312Packages.dask-yarn
- python312Packages.dask-yarn.dist
- python312Packages.ome-zarr
- python312Packages.ome-zarr.dist
- python312Packages.streamz
- python312Packages.streamz.dist

  4 packages failed to build:

- python311Packages.devito
- python311Packages.devito.dist
- python312Packages.devito
- python312Packages.devito.dist

  38 packages built:

- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.dask-awkward
- python311Packages.dask-awkward.dist
- python311Packages.dask-expr
- python311Packages.dask-expr.dist
- python311Packages.dask-gateway
- python311Packages.dask-gateway.dist
- python311Packages.dask-glm
- python311Packages.dask-glm.dist
- python311Packages.dask-ml
- python311Packages.dask-ml.dist
- python311Packages.dask-mpi
- python311Packages.dask-mpi.dist
- python311Packages.datashader
- python311Packages.datashader.dist
- python311Packages.distributed
- python311Packages.distributed.dist
- python311Packages.stumpy
- python311Packages.stumpy.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-expr
- python312Packages.dask-expr.dist
- python312Packages.dask-gateway
- python312Packages.dask-gateway.dist
- python312Packages.dask-glm
- python312Packages.dask-glm.dist
- python312Packages.dask-ml
- python312Packages.dask-ml.dist
- python312Packages.dask-mpi
- python312Packages.dask-mpi.dist
- python312Packages.distributed
- python312Packages.distributed.dist
- python312Packages.stumpy
- python312Packages.stumpy.dist
