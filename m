From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arpack-mpi: workaround darwin link error / append '-mpi' to pname
Date: Sun, 12 Jan 2025 13:56:13 +0000
Message-ID: <371421.c2585744975@nixpkgs.nixlore.dev>
In-Reply-To: <371421@nixpkgs.nixlore.dev>
References: <371421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371421#issuecomment-2585744975
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371421`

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

  :x: 15 packages failed to build:

- librsb
- octavePackages.fits
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- skytemple
- skytemple.dist
- tests.devShellTools.nixos

  :white_check_mark: 110 packages built:

- LPCNet
- arpack
- arpack-mpi
- calculix-ccx
- checkov
- checkov.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- gama
- hal-hardware-analyzer
- igraph
- igraph.dev
- igraph.doc
- jupyter-all
- libleidenalg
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
- python312Packages.energyflow
- python312Packages.energyflow.dist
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
- python312Packages.textnets
- python312Packages.textnets.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- vpv

---
### `aarch64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- octavePackages.fem-fenics
- octavePackages.level-set
- octavePackages.parallel
- octavePackages.sparsersb
- octavePackages.tisean
- octavePackages.vibes
- octavePackages.vrml

  :x: 18 packages failed to build:

- arpack-mpi
- librsb
- octavePackages.fits
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- skytemple
- skytemple.dist
- tests.devShellTools.nixos

  :white_check_mark: 106 packages built:

- LPCNet
- arpack
- calculix-ccx
- checkov
- checkov.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- gama
- hal-hardware-analyzer
- igraph
- igraph.dev
- igraph.doc
- jupyter-all
- libleidenalg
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
- openems
- python312Packages.energyflow
- python312Packages.energyflow.dist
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
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- vpv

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

  :x: 92 packages failed to build:

- LPCNet
- arpack-mpi
- calculix-ccx
- checkov
- checkov.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- gama
- hal-hardware-analyzer
- igraph
- igraph.dev
- igraph.doc
- jupyter-all
- libleidenalg
- minc_widgets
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
- octavePackages.fits
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.image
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
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- tests.devShellTools.nixos

  :white_check_mark: 1 package built:

- arpack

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

  :x: 74 packages failed to build:

- LPCNet
- gama
- hal-hardware-analyzer
- jupyter-all
- minc_widgets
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
- octavePackages.fits
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.image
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
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- tests.devShellTools.nixos

  :white_check_mark: 19 packages built:

- arpack
- arpack-mpi
- calculix-ccx
- checkov
- checkov.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- igraph
- igraph.dev
- igraph.doc
- libleidenalg
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist

---

Not making any judgements. Is this helpful? Anything broke or is this only improvement?
