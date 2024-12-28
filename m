From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arpack: use openblas on darwin; fix build; enable eigen
Date: Sat, 28 Dec 2024 08:20:43 +0000
Message-ID: <367594.c2564266809@nixpkgs.nixlore.dev>
In-Reply-To: <367594@nixpkgs.nixlore.dev>
References: <367594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367594#issuecomment-2564266809
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367594`

---
### `x86_64-linux`

  :fast_forward: 9 packages marked as broken and skipped:

- octavePackages.fem-fenics
- octavePackages.level-set
- octavePackages.parallel
- octavePackages.sparsersb
- octavePackages.tisean
- octavePackages.vibes
- octavePackages.vrml
- python312Packages.textnets
- python312Packages.textnets.dist

  :x: 23 packages failed to build:

- hal-hardware-analyzer
- librsb
- octavePackages.bim
- octavePackages.fits
- octavePackages.msh
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- skytemple
- skytemple.dist

  :white_check_mark: 97 packages built:

- LPCNet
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
- minc_widgets
- octave
- octaveFull
- octavePackages.arduino
- octavePackages.audio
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
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- vpv

all failures currently broken on master
```
Build Status for hal-hardware-analyzer.x86_64-linux on master
✖ (Failed) hal-hardware-analyzer-4.4.1 from 2024-12-23 - https://hydra.nixos.org/build/282858541
Build Status for librsb.x86_64-linux on master
✖ (Failed) librsb-1.2.0.10 from 2024-12-23 - https://hydra.nixos.org/build/282862544
Build Status for octavePackages.bim.x86_64-linux on master
✖ (Dependency failed) octave-9.3.0-bim-1.1.6 from 2024-12-23 - https://hydra.nixos.org/build/282827223
Build Status for octavePackages.fits.x86_64-linux on master
✖ (Failed) octave-9.3.0-fits-1.0.7 from 2024-12-23 - https://hydra.nixos.org/build/282836762
Build Status for octavePackages.msh.x86_64-linux on master
✖ (Dependency failed) octave-9.3.0-msh-1.0.12 from 2024-12-23 - https://hydra.nixos.org/build/282906993
Build Status for python312Packages.skytemple-ssb-debugger.x86_64-linux on master
✖ (Dependency failed) python3.12-skytemple-ssb-debugger-1.8.2 from 2024-12-23 - https://hydra.nixos.org/build/282733000
Build Status for python313Packages.explorerscript.x86_64-linux on master
✖ (Dependency failed) python3.13-explorerscript-0.2.1.post2 from 2024-12-23 - https://hydra.nixos.org/build/282874744
Build Status for python313Packages.igraph.x86_64-linux on master
✖ (Dependency failed) python3.13-igraph-0.11.8 from 2024-12-23 - https://hydra.nixos.org/build/282752950
Build Status for python313Packages.kmapper.x86_64-linux on master
✖ (Dependency failed) python3.13-kmapper-2.1.0 from 2024-12-23 - https://hydra.nixos.org/build/282865902
Build Status for python313Packages.leidenalg.x86_64-linux on master
✖ (Dependency failed) python3.13-leidenalg-0.10.2 from 2024-12-23 - https://hydra.nixos.org/build/282892400
Build Status for python313Packages.skytemple-dtef.x86_64-linux on master
✖ (Dependency failed) python3.13-skytemple-dtef-1.6.1 from 2024-12-23 - https://hydra.nixos.org/build/282834043
Build Status for python313Packages.skytemple-files.x86_64-linux on master
✖ (Dependency failed) python3.13-skytemple-files-1.8.3 from 2024-12-23 - https://hydra.nixos.org/build/282735686
Build Status for python313Packages.skytemple-ssb-debugger.x86_64-linux on master
✖ (Dependency failed) python3.13-skytemple-ssb-debugger-1.8.2 from 2024-12-23 - https://hydra.nixos.org/build/282819748
Build Status for skytemple.x86_64-linux on master
✖ (Dependency failed) skytemple-1.8.3 from 2024-12-23 - https://hydra.nixos.org/build/282899697
```
