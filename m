From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zziplib: 0.13.79 -> 0.13.80
Date: Tue, 15 Jul 2025 17:16:20 +0000
Message-ID: <415514.c3074494275@nixpkgs.nixlore.dev>
In-Reply-To: <415514@nixpkgs.nixlore.dev>
References: <415514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415514#issuecomment-3074494275
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415514`
Commit: `5c11b8a19e14be0fdad683e9f1fb3034c9a588e8`

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 57 packages failed to build:

- aider-chat (python312Packages.aider-chat)
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist (python312Packages.aider-chat.dist)
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- clevis
- clevis.man
- denemo
- disorderfs
- extractpdfmark
- frescobaldi
- frescobaldi.dist
- glom
- glom.dev
- glom.devdoc
- glom.doc
- glom.lib
- gnucobol
- gnucobol.bin
- gnucobol.dev
- gnucobol.lib
- gummi
- hqplayer-desktop
- hqplayer-desktop.doc
- jasp-desktop
- jetbrains.dataspell
- rep (kakounePlugins.rep)
- labplot
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- luksmeta
- python312Packages.cypari
- python312Packages.cypari.dist
- python312Packages.jianpu-ly
- python312Packages.jianpu-ly.dist
- python313Packages.cypari
- python313Packages.cypari.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- skribilo
- solfege
- tang
- tang.man
- tests.texlive.binaries

  :white_check_mark: 317 packages built:

- R
- R.tex
- advi
- alephone
- alephone.icons
- aligator
- aligator.doc
- apostrophe
- asymptote
- asymptote.doc
- asymptote.info
- asymptote.man
- asymptote.tex
- auctex
- auctex.tex
- auto-multiple-choice
- avrdude
- avrdudess
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- bonmin
- c-intro-and-ref
- cantor (libsForQt5.cantor, plasma5Packages.cantor)
- casadi
- catdvi
- catdvi.dev
- cddlib
- cegui
- cgt-calc
- cgt-calc.dist
- crocoddyl
- crocoddyl.doc
- dblatex
- dblatexFull
- digikam
- dot2tex (python313Packages.dot2tex)
- dot2tex.dist (python313Packages.dot2tex.dist)
- eclib
- enblend-enfuse
- evince
- evince.dev
- evince.devdoc
- fastcap
- fastcap.doc
- gap
- gap-full
- gap-minimal
- gfan
- giac
- giac-with-xcas
- giac.doc
- git-sim
- git-sim.dist
- git-unroll
- go-away
- gp2c
- guile-irregex
- guile-json-rpc
- guile-lsp-server
- guile-srfi-145
- guile-srfi-180
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- hid-tools
- hid-tools.dist
- hugin
- inkscape-extensions.textext
- inkscape-extensions.textext.dist
- iotas
- ipe
- klipper-firmware
- klipper-flash
- latte-integrale
- lcalc
- lua51Packages.luazip
- luaPackages.luazip (lua52Packages.luazip)
- lua53Packages.luazip
- luajitPackages.luazip
- manga-cli
- manim (python313Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python313Packages.manim.dist)
- mate.atril
- miktex
- milkytracker
- mim-solvers
- mitscheme
- mitschemeX11
- mpd
- mpd-small
- mpd-small.doc
- mpd.doc
- mpd.man
- mudlet
- ndcurves
- ndcurves.doc
- ne
- nuweb
- ogre (ogre_14)
- ogre_13
- opendungeons
- openmolcas
- opentx
- paperwork
- paperwork.dist
- pari
- phosh
- phosh-mobile-settings
- pinocchio
- pinocchio.doc
- polymake
- postgresql13Packages.plr
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresqlPackages.plr (postgresql17Packages.plr)
- postgresql18Packages.plr
- proxsuite-nlp
- proxsuite-nlp.doc
- python312Packages.aerosandbox
- python312Packages.aerosandbox.dist
- python312Packages.aligator
- python312Packages.aligator.doc
- python312Packages.casadi
- python312Packages.cnvkit
- python312Packages.cnvkit.dist
- python312Packages.crocoddyl
- python312Packages.crocoddyl.doc
- python312Packages.cypari2
- python312Packages.cypari2.dist
- python312Packages.dot2tex
- python312Packages.dot2tex.dist
- python312Packages.example-robot-data
- python312Packages.example-robot-data.doc
- python312Packages.flyingsquid
- python312Packages.flyingsquid.dist
- python312Packages.fpylll
- python312Packages.fpylll.dist
- python312Packages.manim
- python312Packages.manim-slides
- python312Packages.manim-slides.dist
- python312Packages.manim.dist
- python312Packages.manimgl
- python312Packages.manimgl.dist
- python312Packages.mim-solvers
- python312Packages.ndcurves
- python312Packages.ndcurves.doc
- python312Packages.neuralfoil
- python312Packages.neuralfoil.dist
- python312Packages.pgmpy
- python312Packages.pgmpy.dist
- python312Packages.pinocchio
- python312Packages.pinocchio.doc
- python312Packages.proxsuite-nlp
- python312Packages.proxsuite-nlp.doc
- python312Packages.pylatex
- python312Packages.pylatex.dist
- python312Packages.pypandoc
- python312Packages.pypandoc.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.rchitect
- python312Packages.rchitect.dist
- python312Packages.recoll
- python312Packages.rivet
- python312Packages.rpy2
- python312Packages.rpy2.dist
- python312Packages.sphinxcontrib-bayesnet
- python312Packages.sphinxcontrib-bayesnet.dist
- python312Packages.sphinxcontrib-tikz
- python312Packages.sphinxcontrib-tikz.dist
- python312Packages.tsid
- python312Packages.tsid.doc
- python312Packages.xgboost
- python312Packages.xgboost.dist
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.casadi
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.cypari2
- python313Packages.cypari2.dist
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.flyingsquid
- python313Packages.flyingsquid.dist
- python313Packages.fpylll
- python313Packages.fpylll.dist
- python313Packages.manim-slides
- python313Packages.manim-slides.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
- python313Packages.pgmpy
- python313Packages.pgmpy.dist
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.proxsuite-nlp
- python313Packages.proxsuite-nlp.doc
- python313Packages.pylatex
- python313Packages.pylatex.dist
- python313Packages.pypandoc
- python313Packages.pypandoc.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.rchitect
- python313Packages.rchitect.dist
- recoll (python313Packages.recoll)
- rivet (python313Packages.rivet)
- python313Packages.rpy2
- python313Packages.rpy2.dist
- python313Packages.sphinxcontrib-bayesnet
- python313Packages.sphinxcontrib-bayesnet.dist
- python313Packages.sphinxcontrib-tikz
- python313Packages.sphinxcontrib-tikz.dist
- python313Packages.tsid
- python313Packages.tsid.doc
- python313Packages.xgboost
- python313Packages.xgboost.dist
- qmk
- qmk.dist
- quarto
- radian
- radian.dist
- ravedude
- recoll-nox
- resorter
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc
- sagetex.tex
- scmutils
- singular
- spark (spark3, spark_3_5)
- spark_3_4
- spip
- stuntrally
- sushi
- sympow
- tests.pkg-config.defaultPkgConfigPackages.libR
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.chktex
- tests.texlive.context
- tests.texlive.defaultLanguage.etex
- tests.texlive.defaultLanguage.latex
- tests.texlive.defaultLanguage.luatex
- tests.texlive.dvipng.basic
- tests.texlive.dvipng.ghostscript
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.opentype-fonts.lualatex
- tests.texlive.opentype-fonts.xelatex
- tests.texlive.repstopdf
- tests.texlive.rpdfcrop
- tests.texlive.shebangs
- tests.texlive.texdoc
- texliveBasic
- texliveBasic.info
- texliveBasic.man
- texliveBookPub
- texliveBookPub.info
- texliveBookPub.man
- texliveConTeXt
- texliveConTeXt.info
- texliveConTeXt.man
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveGUST
- texliveGUST.info
- texliveGUST.man
- texliveInfraOnly
- texliveInfraOnly.info
- texliveInfraOnly.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- texliveMinimal
- texliveMinimal.info
- texliveMinimal.man
- texliveSmall
- texliveSmall.info
- texliveSmall.man
- texliveTeTeX
- texliveTeTeX.info
- texliveTeTeX.man
- texmacs
- thepeg
- therion
- tinygo
- tsid
- tsid.doc
- visp
- vscode-extensions.reditorsupport.r
- wayback-machine-archiver
- wayback-machine-archiver.dist
- xgboost
- xgboostWithCuda
- yosys-bluespec
- zathura
- zziplib

---

Error logs: `aarch64-linux`

aider-chat
<pre>FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_lua - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_matlab - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_ocaml - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_ocaml_interface - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_php - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_pony - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_properties - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_python - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_r - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_racket - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_ruby - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_rust - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_scala - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_solidity - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_swift - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_tsx - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_typescript - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_udev - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_repo_map_sample_code_base - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
===== 42 failed, 421 passed, 1 skipped, 11 deselected in 264.27s (0:04:24) =====</pre>

aider-chat-with-bedrock
<pre>FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_lua - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_matlab - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_ocaml - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_ocaml_interface - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_php - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_pony - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_properties - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_python - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_r - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_racket - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_ruby - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_rust - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_scala - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_solidity - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_swift - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_tsx - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_typescript - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_udev - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_repo_map_sample_code_base - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
===== 42 failed, 421 passed, 1 skipped, 11 deselected in 115.64s (0:01:55) =====</pre>

aider-chat-with-browser
<pre>FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_lua - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_matlab - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_ocaml - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_ocaml_interface - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_php - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_pony - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_properties - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_python - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_r - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_racket - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_ruby - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_rust - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_scala - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_solidity - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_swift - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_tsx - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_typescript - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_udev - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_repo_map_sample_code_base - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
===== 42 failed, 421 passed, 1 skipped, 11 deselected in 269.27s (0:04:29) =====</pre>

aider-chat-with-help
<pre>FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_lua - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_matlab - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_ocaml - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_ocaml_interface - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_php - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_pony - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_properties - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_python - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_r - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_racket - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_ruby - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_rust - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_scala - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_solidity - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_swift - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_tsx - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_typescript - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_udev - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_repo_map_sample_code_base - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
===== 42 failed, 421 passed, 1 skipped, 11 deselected in 284.29s (0:04:44) =====</pre>

extractpdfmark
<pre>unpacking source archive /nix/store/m75lqgskfmxs5kyqbqsrjlhih530i4sb-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: autoreconfPhase
@nix {"action":"setPhase","phase":"autoreconfPhase"}
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
configure.ac:184: warning: macro 'AM_ICONV' not found in library
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/21rsk4nascgiam2qvd05xnl0g9d64klz-autoconf-2.72/bin/autoconf --force
configure.ac:184: error: possibly undefined macro: AM_ICONV
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/21rsk4nascgiam2qvd05xnl0g9d64klz-autoconf-2.72/bin/autoconf failed with exit status: 1</pre>

gnucobol
<pre>make[4]: Leaving directory '/build/gnucobol-3.2/doc'
make[3]: Leaving directory '/build/gnucobol-3.2/doc'
make[2]: Leaving directory '/build/gnucobol-3.2/doc'
Making install in tests
make[2]: Entering directory '/build/gnucobol-3.2/tests'
Making install in cobol85
make[3]: Entering directory '/build/gnucobol-3.2/tests/cobol85'
make[4]: Entering directory '/build/gnucobol-3.2/tests/cobol85'
make[4]: Nothing to be done for 'install-exec-am'.
make[4]: Nothing to be done for 'install-data-am'.
make[4]: Leaving directory '/build/gnucobol-3.2/tests/cobol85'
make[3]: Leaving directory '/build/gnucobol-3.2/tests/cobol85'
make[3]: Entering directory '/build/gnucobol-3.2/tests'
make[4]: Entering directory '/build/gnucobol-3.2/tests'
make[4]: Nothing to be done for 'install-exec-am'.
make[4]: Nothing to be done for 'install-data-am'.
make[4]: Leaving directory '/build/gnucobol-3.2/tests'
make[3]: Leaving directory '/build/gnucobol-3.2/tests'
make[2]: Leaving directory '/build/gnucobol-3.2/tests'
make[1]: Leaving directory '/build/gnucobol-3.2'</pre>

gummi
<pre>configure.ac:22: warning: AM_NLS is m4_require'd but not m4_defun'd
aclocal.m4:457: IT_PROG_INTLTOOL is expanded from...
configure.ac:22: the top level
configure.ac:36: warning: AM_PATH_GTK_3_0 is deprecated, use PKG_CHECK_MODULES([GTK], [gtk+-3.0]) instead
aclocal.m4:250: AM_PATH_GTK_3_0 is expanded from...
configure.ac:36: the top level
configure.ac:36: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:36: You should run autoupdate.
./lib/autoconf/general.m4:2995: AC_TRY_RUN is expanded from...
aclocal.m4:250: AM_PATH_GTK_3_0 is expanded from...
configure.ac:36: the top level
configure.ac:36: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:36: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
aclocal.m4:250: AM_PATH_GTK_3_0 is expanded from...
configure.ac:36: the top level
configure:4717: error: possibly undefined macro: AM_NLS
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/21rsk4nascgiam2qvd05xnl0g9d64klz-autoconf-2.72/bin/autoconf failed with exit status: 1</pre>

python312Packages.cypari
<pre>copying cypari/py2tests.py -> build/lib.linux-aarch64-cpython-312/cypari
running build_ext
Building gmp ...
Extracting gmp source code ...
Configuring gmp with ./configure --build=x86_64-none-none --prefix=/build/source/libcache/gmp --with-pic
checking build system type... x86_64-none-none
checking host system type... x86_64-none-none
checking for a BSD-compatible install... /nix/store/yh10czs8i3ppbhz780ix1m2xw98g74j9-coreutils-9.7/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/yh10czs8i3ppbhz780ix1m2xw98g74j9-coreutils-9.7/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking ABI=64
checking compiler gcc -O2 -pedantic -fomit-frame-pointer -m64 ... no
configure: error: could not find a working compiler, see config.log for details
***Failed to build PARI library***

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.cypari
<pre>copying cypari/__init__.py -> build/lib.linux-aarch64-cpython-313/cypari
running build_ext
Building gmp ...
Extracting gmp source code ...
Configuring gmp with ./configure --build=x86_64-none-none --prefix=/build/source/libcache/gmp --with-pic
checking build system type... x86_64-none-none
checking host system type... x86_64-none-none
checking for a BSD-compatible install... /nix/store/yh10czs8i3ppbhz780ix1m2xw98g74j9-coreutils-9.7/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/yh10czs8i3ppbhz780ix1m2xw98g74j9-coreutils-9.7/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking ABI=64
checking compiler gcc -O2 -pedantic -fomit-frame-pointer -m64 ... no
configure: error: could not find a working compiler, see config.log for details
***Failed to build PARI library***

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

tests.texlive.binaries
<pre>failed 'optexcount --version' (exit code: 1)
  > SyntaxError: Non-UTF-8 code starting with '\x99' in file /nix/store/qqgqvqgm63nfr9cw938vdcvxqc09p9bg-texlive-binaries/bin/optexcount on line 3, but no encoding declared; see https://peps.python.org/pep-0263/ for details
tested 462 binaries: 21 ignored, 2 broken, 1 failed</pre>
