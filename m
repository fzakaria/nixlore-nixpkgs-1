From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: add a disableUnshare option
Date: Tue, 07 Jan 2025 12:55:00 +0000
Message-ID: <371387.c2575233475@nixpkgs.nixlore.dev>
In-Reply-To: <371387@nixpkgs.nixlore.dev>
References: <371387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371387#issuecomment-2575233475
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371387`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- hpmyroom

  :x: 8 packages failed to build:

- clmagma
- epson-201106w
- epson-201401w
- epson-workforce-635-nx625-series
- epson_201207w
- hqplayerd
- lattice-diamond
- nice-dcv-client

  :white_check_mark: 145 packages built:

- apkg
- apkg.dist
- clair
- createrepo_c
- dell-530cdn
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- dnf-plugins-core (python312Packages.dnf-plugins-core)
- dnf-plugins-core.man (python312Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- dnf5
- dnf5.man
- doodle
- dsseries
- dtrx
- dtrx.dist
- epkowa
- epm
- epson-escpr2
- febio
- febio-studio
- flatpak-builder
- flatpak-builder.doc
- flatpak-builder.installedTests
- flatpak-builder.man
- garble
- gnunet
- gnunet-gtk
- gutenprintBin
- hydra
- hydra.doc
- intel-ocl
- libdnf
- libdnf.dev
- libdnf.py (python312Packages.libdnf ,python312Packages.libdnf.dev ,python312Packages.libdnf.py)
- libextractor
- libfprint-focaltech-2808-a658
- libmamba
- libmodulemd
- libmodulemd.bin
- libmodulemd.dev
- libmodulemd.devdoc
- libmodulemd.man
- libmodulemd.py (python312Packages.libmodulemd ,python312Packages.libmodulemd.bin ,python312Packages.libmodulemd.dev ,python312Packages.libmodulemd.devdoc ,python312Packages.libmodulemd.man ,python312Packages.libmodulemd.py)
- libsolv
- megacli
- microdnf
- micromamba
- mkl
- openscap
- perccli
- perl538Packages.RPM2
- perl538Packages.RPM2.devdoc
- perl540Packages.RPM2
- perl540Packages.RPM2.devdoc
- plasticity
- postscript-lexmark
- python312Packages.conda
- python312Packages.conda-libmamba-solver
- python312Packages.conda-libmamba-solver.dist
- python312Packages.conda.dist
- python312Packages.dnf4
- python312Packages.dnf4.man
- python312Packages.dnf4.py
- python312Packages.libmambapy
- python312Packages.libmambapy.dist
- python312Packages.mkl-service
- python312Packages.mkl-service.dist
- python312Packages.osc
- python312Packages.osc.dist
- rpm (python312Packages.rpm)
- rpm.debug (python312Packages.rpm.debug)
- rpm.dev (python312Packages.rpm.dev)
- rpm.man (python312Packages.rpm.man)
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.conda.dist
- python313Packages.dnf-plugins-core
- python313Packages.dnf-plugins-core.man
- python313Packages.dnf4
- python313Packages.dnf4.man
- python313Packages.dnf4.py
- python313Packages.libdnf (python313Packages.libdnf.dev ,python313Packages.libdnf.py)
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python313Packages.libmodulemd (python313Packages.libmodulemd.bin ,python313Packages.libmodulemd.dev ,python313Packages.libmodulemd.devdoc ,python313Packages.libmodulemd.man ,python313Packages.libmodulemd.py)
- python313Packages.mkl-service
- python313Packages.mkl-service.dist
- python313Packages.osc
- python313Packages.osc.dist
- python313Packages.rpm
- python313Packages.rpm.debug
- python313Packages.rpm.dev
- python313Packages.rpm.man
- realvnc-vnc-viewer
- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man
- rpmextract
- scaleft
- snowsql
- storcli
- storcli2
- taler-challenger
- taler-exchange
- taler-merchant
- taler-sync
- tdnf
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars
- tests.replaceVars.replaceVars-succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tsm-client
- tsm-client-withGui
- utsushi-networkscan
- vdrPlugins.xineliboutput
- vk-messenger
- yandex-disk
