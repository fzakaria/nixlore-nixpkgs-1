From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfaketime: 0.9.11 (linux), 0.9.10 (darwin) -> 0.9.12
Date: Mon, 09 Jun 2025 17:52:03 +0000
Message-ID: <414782.r2910860194@nixpkgs.nixlore.dev>
In-Reply-To: <414782@nixpkgs.nixlore.dev>
References: <414782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414782#pullrequestreview-2910860194
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Something is still wrong I guess :/

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414782`
Commit: `e4c81586ef3fa7c1202a33bcc71b818ae5d90e45`

---
### `aarch64-darwin`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 286 packages failed to build:

- R
- R.tex
- advi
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
- aligator
- aligator.doc
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- asymptote
- asymptote.doc
- asymptote.info
- asymptote.man
- asymptote.tex
- auctex
- auctex.tex
- auto-multiple-choice
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- bonmin
- c-intro-and-ref
- casadi
- catdvi
- catdvi.dev
- cddlib
- cgt-calc
- cgt-calc.dist
- clearlyU
- console-setup
- creep
- crocoddyl
- crocoddyl.doc
- darwin.linux-builder
- darwin.linux-builder-x86_64
- dblatex
- dblatexFull
- dictdDBs.wiktionary
- dictdDBs.wordnet
- diffoscope
- diffoscope.dist
- diffoscope.man
- dot2tex (python312Packages.dot2tex)
- dot2tex.dist (python312Packages.dot2tex.dist)
- eclib
- efont-unicode
- efont-unicode.bdf
- envypn-font
- extractpdfmark
- gap
- gap-full
- gap-minimal
- gfan
- giac
- giac.doc
- git-unroll
- gnucobol
- gnucobol.bin
- gnucobol.dev
- gnucobol.lib
- gp2c
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- inkscape-extensions.textext
- inkscape-extensions.textext.dist
- rep (kakounePlugins.rep)
- latte-integrale
- lcalc
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- mim-solvers
- ndcurves
- ndcurves.doc
- ne
- nuweb
- pari
- pinocchio
- pinocchio.doc
- postgresql13Packages.plr
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresqlPackages.plr (postgresql17Packages.plr)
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
- python312Packages.cypari
- python312Packages.cypari.dist
- python312Packages.cypari2
- python312Packages.cypari2.dist
- python312Packages.example-robot-data
- python312Packages.example-robot-data.doc
- python312Packages.flyingsquid
- python312Packages.flyingsquid.dist
- python312Packages.fpylll
- python312Packages.fpylll.dist
- python312Packages.jianpu-ly
- python312Packages.jianpu-ly.dist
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
- python312Packages.radian
- python312Packages.radian.dist
- python312Packages.rchitect
- python312Packages.rchitect.dist
- recoll (python312Packages.recoll)
- rivet (python312Packages.rivet)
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
- python313Packages.cypari
- python313Packages.cypari.dist
- python313Packages.cypari2
- python313Packages.cypari2.dist
- python313Packages.dot2tex
- python313Packages.dot2tex.dist
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.flyingsquid
- python313Packages.flyingsquid.dist
- python313Packages.fpylll
- python313Packages.fpylll.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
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
- python313Packages.radian
- python313Packages.radian.dist
- python313Packages.rchitect
- python313Packages.rchitect.dist
- python313Packages.recoll
- python313Packages.rivet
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
- quarto
- recoll-nox
- resorter
- rstudio
- rstudioWrapper
- sage
- sageWithDoc
- sagetex.tex
- siji
- siji.bdf
- singular
- skribilo
- spark (spark3, spark_3_5)
- spark_3_4
- spip
- sympow
- tests.pkg-config.defaultPkgConfigPackages.libR
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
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
- tests.texlive.texdoc
- tewi-font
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
- therion
- tsid
- tsid.doc
- ucs-fonts
- ucs-fonts.bdf
- uni-vga
- uni-vga.bdf
- unifont
- unstructured-api
- visp
- vscode-extensions.reditorsupport.r
- wayback-machine-archiver
- wayback-machine-archiver.dist
- xgboost
- yosys-bluespec

  :white_check_mark: 7 packages built:

- libfaketime
- tests.texlive.chktex
- tests.texlive.repstopdf
- tests.texlive.rpdfcrop
- texliveInfraOnly
- texliveInfraOnly.info
- texliveInfraOnly.man

---

Error logs: `aarch64-darwin`

clearlyU
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7hcfcpsrk7m92g4rqv41lb0v9vgdzwhm-cu12-1.9.tgz
source root is cu12-1.9
setting SOURCE_DATE_EPOCH to timestamp 1148675185 of file "cu12-1.9/cu12.bdf"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
/nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 1771: 33638 Killed: 9               faketime -f "1970-01-01 00:00:01" fonttosfnt -g 2 -m 2 -v -o "$name.otb" "$i"</pre>

creep
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7vzw8ah9sbzw3frak1131kldqkpf7ax2-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
/nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 1770: 33554 Killed: 9               faketime -f "1970-01-01 00:00:01" fonttosfnt -g 2 -m 2 -o creep.otb creep.bdf</pre>

dictdDBs.wiktionary
<pre>Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
/nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 1774: 33589 Killed: 9               faketime -f "$source_date" /nix/store/v0vy1c59f0vf71h64caw17hzymvg0zms-python3-3.12.10/bin/python3.12 -O /nix/store/8x8b6sa0hxa5rvjdv0iid01b3flafw2c-wiktionary2dict.py "/nix/store/3v201lg8ghp6a2bqlmcccp5kn71bzsid-enwiktionary-20240901-pages-articles.xml.bz2"</pre>

dictdDBs.wordnet
<pre>/nix/store/5pc2ry984m01bwwygs2mwkm6djqsxiby-builder.sh: line 10: 33506 Killed: 9               faketime -f "$source_date" python /nix/store/6as08v9v0g9qr173hyz4brxf4zvx7n0z-wordnet_structures.py $DATA</pre>

efont-unicode
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/acxm9p2pl7byxv7facrbmry7chirwqqd-efont-unicode-bdf-0.4.2.tar.bz2
source root is efont-unicode-bdf-0.4.2
setting SOURCE_DATE_EPOCH to timestamp 1095248534 of file "efont-unicode-bdf-0.4.2/h12_bi.bdf"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
/nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 1779: 34268 Killed: 9               faketime -f "1970-01-01 00:00:01" fonttosfnt -v -m 2 -o "${f%.bdf}.otb" "$f"</pre>

envypn-font
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
/nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 1773: 33682 Killed: 9               faketime -f "1970-01-01 00:00:01" fonttosfnt -v -o "$(basename "$i" .pcf.gz)".otb "$i"</pre>

siji
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/y7inc0zg5gchhrq74kb6fds212w2w7a9-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
/nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 1774: 33835 Killed: 9               faketime -f "1970-01-01 00:00:01" fonttosfnt -v -o "$name.otb" "$i"</pre>

tewi-font
<pre>@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/bash
mkdir -p out
bdftopcf tewi-medium-11.bdf | gzip -9 -n > out/tewi-medium-11.pcf.gz
bdftopcf tewi-bold-11.bdf | gzip -9 -n > out/tewi-bold-11.pcf.gz
bdftopcf tewifw-medium-11.bdf | gzip -9 -n > out/tewifw-medium-11.pcf.gz
bdftopcf tewifw-bold-11.bdf | gzip -9 -n > out/tewifw-bold-11.pcf.gz
scripts/mkvar tewi2a-medium-11.bdf
bdftopcf tewi2a-medium-11.bdf | gzip -9 -n > out/tewi2a-medium-11.pcf.gz
scripts/mkvar tewihm-medium-11.bdf
bdftopcf tewihm-medium-11.bdf | gzip -9 -n > out/tewihm-medium-11.pcf.gz
scripts/mkvar tewii-medium-11.bdf
bdftopcf tewii-medium-11.bdf | gzip -9 -n > out/tewii-medium-11.pcf.gz
scripts/mkvar tewi2a-bold-11.bdf
bdftopcf tewi2a-bold-11.bdf | gzip -9 -n > out/tewi2a-bold-11.pcf.gz
scripts/mkvar tewihm-bold-11.bdf
bdftopcf tewihm-bold-11.bdf | gzip -9 -n > out/tewihm-bold-11.pcf.gz
scripts/mkvar tewii-bold-11.bdf
bdftopcf tewii-bold-11.bdf | gzip -9 -n > out/tewii-bold-11.pcf.gz
/nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 278: 34064 Killed: 9               faketime -f "1970-01-01 00:00:01" fonttosfnt -v -o "$name.otb" "$i"</pre>

uni-vga
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ki2fcxm688iiqf5ypisnq2cx0xk0b6ds-uni-vga.tgz
source root is uni_vga
setting SOURCE_DATE_EPOCH to timestamp 1009089445 of file "uni_vga/u_vga16.bdf"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in .
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
/nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 1775: 33774 Killed: 9               faketime -f "1970-01-01 00:00:01" fonttosfnt -v -o u_vga16.otb u_vga16.bdf</pre>

unifont
<pre>Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
/nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 1774: 34094 Killed: 9               faketime -f "1970-01-01 00:00:01" fonttosfnt -g 2 -m 2 -v -o "unifont.otb" "/nix/store/bksnfdqc80lb4r1a3symppmbbhymzwsm-unifont-16.0.03.pcf.gz"</pre>
