From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] arpack: add ISO C binding and top arpack-mpi attribute
Date: Sat, 04 Jan 2025 21:44:43 +0000
Message-ID: <367463.c2571419560@nixpkgs.nixlore.dev>
In-Reply-To: <367463@nixpkgs.nixlore.dev>
References: <367463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367463#issuecomment-2571419560
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367463`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- octavePackages.fem-fenics
- octavePackages.level-set
- octavePackages.parallel
- octavePackages.sparsersb
- octavePackages.tisean
- octavePackages.vibes
- octavePackages.vrml

  :x: 1 package failed to build:

- octavePackages.fits

  :white_check_mark: 125 packages built:

- LPCNet
- arpack
- arpack-mpi
- calculix
- checkov
- checkov.dist
- gama
- hal-hardware-analyzer
- igraph
- igraph.dev
- igraph.doc
- jupyter-all
- libleidenalg
- librsb
- minc_widgets
- octave
- octaveFull
- octavePackages.arduino
- octavePackages.audio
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
- octavePackages.geometry
- octavePackages.gsl
- octavePackages.image
- octavePackages.image-acquisition
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.ltfat
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.ocl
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
- octavePackages.strings
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- octopus
- openems
- python311Packages.explorerscript
- python311Packages.explorerscript.dist
- python311Packages.igraph
- python311Packages.igraph.dist
- python311Packages.kmapper
- python311Packages.kmapper.dist
- python311Packages.leidenalg
- python311Packages.leidenalg.dist
- python311Packages.python-csxcad
- python311Packages.python-csxcad.dist
- python311Packages.python-openems
- python311Packages.python-openems.dist
- python311Packages.scikit-tda
- python311Packages.scikit-tda.dist
- python311Packages.skytemple-dtef
- python311Packages.skytemple-dtef.dist
- python311Packages.skytemple-files
- python311Packages.skytemple-files.dist
- python311Packages.skytemple-ssb-debugger
- python311Packages.skytemple-ssb-debugger.dist
- python311Packages.textnets
- python311Packages.textnets.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- skytemple
- skytemple.dist
- vpv
