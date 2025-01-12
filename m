From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arpack-mpi: workaround darwin link error / append '-mpi' to pname
Date: Sun, 12 Jan 2025 16:27:25 +0000
Message-ID: <371421.c2585798873@nixpkgs.nixlore.dev>
In-Reply-To: <371421@nixpkgs.nixlore.dev>
References: <371421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371421#issuecomment-2585798873
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371421`

---
### `x86_64-darwin`

  :fast_forward: 20 packages marked as broken and skipped:

- librsb
- octavePackages.fem-fenics
- octavePackages.gsl
- octavePackages.level-set
- octavePackages.ocl
- octavePackages.parallel
- octavePackages.sparsersb
- octavePackages.strings
- octavePackages.tisean
- octavePackages.vibes
- octavePackages.vrml
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- vpv

  :x: 13 packages failed to build:

- LPCNet
- hal-hardware-analyzer
- minc_widgets
- octaveFull
- octavePackages.fits
- octavePackages.geometry
- octavePackages.mapping
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist

  :white_check_mark: 79 packages built:

- arpack
- arpack-mpi
- calculix-ccx
- checkov
- checkov.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- gama
- igraph
- igraph.dev
- igraph.doc
- jupyter-all
- libleidenalg
- octave
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.data-smoothing
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.econometrics
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.image
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.ltfat
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optim
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist

---

### `aarch64-darwin`

  :fast_forward: 22 packages marked as broken and skipped:

- librsb
- octavePackages.fem-fenics
- octavePackages.gsl
- octavePackages.level-set
- octavePackages.ocl
- octavePackages.parallel
- octavePackages.sparsersb
- octavePackages.strings
- octavePackages.tisean
- octavePackages.vibes
- octavePackages.vrml
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- vpv

  :x: 12 packages failed to build:

- LPCNet
- hal-hardware-analyzer
- minc_widgets
- octavePackages.fits
- octavePackages.geometry
- octavePackages.mapping
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist

  :white_check_mark: 80 packages built:

- arpack
- arpack-mpi
- calculix-ccx
- checkov
- checkov.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- gama
- igraph
- igraph.dev
- igraph.doc
- jupyter-all
- libleidenalg
- octave
- octaveFull
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.data-smoothing
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.econometrics
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.image
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.ltfat
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optim
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist

octaveFull failed on darwin x64 due to `sandbox = true` as needs relaxed sandbox as it passed on aarch64 with `sandbox = relaxed`. all other failures are also failures on master.  @wolfgangwalther not sure what is going on with your darwin systems.
