From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: 2022-final -> 2023.202411
Date: Tue, 23 Jan 2024 12:18:54 +0000
Message-ID: <281054.c1905939644@nixpkgs.nixlore.dev>
In-Reply-To: <281054@nixpkgs.nixlore.dev>
References: <281054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281054#issuecomment-1905939644
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 281054` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages marked as broken and skipped:

- golden-cheetah-bin
- python312Packages.abjad
- python312Packages.abjad.dist
- python312Packages.nbdev
- python312Packages.nbdev.dist
- python312Packages.pplpy
- python312Packages.pplpy.dist
- python312Packages.pplpy.doc
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.recoll
- python312Packages.rpy2
- python312Packages.rpy2.dist
- python312Packages.sphinxcontrib-bayesnet
- python312Packages.sphinxcontrib-bayesnet.dist
- python312Packages.sphinxcontrib-tikz
- python312Packages.sphinxcontrib-tikz.dist
- rocmPackages.rdc
- rocmPackages.rdc.doc
- rocmPackages_5.rdc
- rocmPackages_5.rdc.doc
- spring
- springLobby

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  29 packages failed to build:

- auctex
- auctex.tex
- blahtexml
- blahtexml.doc
- cantor (libsForQt5.cantor ,plasma5Packages.cantor)
- frescobaldi
- frescobaldi.dist
- labplot
- pynac
- python311Packages.abjad
- python311Packages.abjad.dist
- python311Packages.cnvkit
- python311Packages.cnvkit.dist
- <s>python311Packages.radian</s> (built on second try)
- python311Packages.radian.dist
- python311Packages.unstructured
- python311Packages.unstructured.dist
- python312Packages.cypari2
- python312Packages.cypari2.dist
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip ,rocmPackages_5.mivisionx ,rocmPackages_5.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_5.mivisionx-cpu)
- rocmPackages.mivisionx-opencl (rocmPackages_5.mivisionx-opencl)
- rocmPackages.rocprofiler (rocmPackages_5.rocprofiler)
- sage
- sageWithDoc
- xyce
- <s>xyce-parallel</s> (built on second try)
- xyce-parallel.doc
- xyce.doc

  222 packages built:

- R
- R.tex
- advi
- apostrophe
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- asymptote
- auto-multiple-choice
- avrdude
- avrdudess
- biber
- biber-ms
- biber-ms.devdoc
- biber.devdoc
- bluespec
- bluespec.doc
- catdvi
- catdvi.dev
- cddlib
- clevis
- clevis.man
- dblatex
- dblatexFull
- denemo
- diffoscope
- diffoscope.dist
- diffoscope.man
- digikam
- disorderfs
- dot2tex (python311Packages.dot2tex)
- dot2tex.dist (python311Packages.dot2tex.dist)
- dwarf-fortress-packages.dwarf-fortress-full
- dwarf-therapist (dwarf-fortress-packages.dwarf-therapist)
- dwarf-fortress-packages.dwarf-therapist-original
- eclib
- enblend-enfuse
- evince (gnome.evince)
- evince.dev (gnome.evince.dev)
- evince.devdoc (gnome.evince.devdoc)
- gap
- gap-full
- gap-minimal
- gfan
- giac
- giac-with-xcas
- giac.doc
- glom
- glom.dev
- glom.devdoc
- glom.doc
- glom.lib
- gnome.sushi
- gnu-cobol
- gnu-cobol.bin
- gnu-cobol.dev
- gnu-cobol.lib
- gp2c
- gummi
- herwig
- hqplayer-desktop
- hqplayer-desktop.doc
- hugin
- inkscape-extensions.textext
- inkscape-extensions.textext.dist
- ipe
- iwona
- jasp-desktop
- jetbrains.dataspell
- rep (kakounePlugins.rep)
- klipper-firmware
- klipper-flash
- latte-integrale
- lcalc
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- luksmeta
- manga-cli
- manim
- manim.dist
- mate.atril
- mitscheme
- mitschemeX11
- ne
- nix-init
- nuweb
- openmolcas
- opentx
- paperwork
- paperwork.dist
- pari
- phosh
- phosh-mobile-settings
- polymake
- postgresql12JitPackages.plr
- postgresql12Packages.plr
- postgresql13JitPackages.plr
- postgresql13Packages.plr
- postgresql14JitPackages.plr
- postgresql14Packages.plr
- postgresqlJitPackages.plr (postgresql15JitPackages.plr)
- postgresqlPackages.plr (postgresql15Packages.plr)
- postgresql16JitPackages.plr
- postgresql16Packages.plr
- python311Packages.cypari2
- python311Packages.cypari2.dist
- python311Packages.cysignals
- python311Packages.cysignals.dist
- python311Packages.fpylll
- python311Packages.fpylll.dist
- python311Packages.nbdev
- python311Packages.nbdev.dist
- python311Packages.pplpy
- python311Packages.pplpy.dist
- python311Packages.pplpy.doc
- python311Packages.primecountpy
- python311Packages.primecountpy.dist
- python311Packages.pylatex
- python311Packages.pylatex.dist
- python311Packages.pypandoc
- python311Packages.pypandoc.dist
- python311Packages.pytikz-allefeld
- python311Packages.pytikz-allefeld.dist
- python311Packages.rchitect
- python311Packages.rchitect.dist
- recoll (python311Packages.recoll)
- rivet (python311Packages.rivet)
- python311Packages.rpy2
- python311Packages.rpy2.dist
- python311Packages.sphinxcontrib-bayesnet
- python311Packages.sphinxcontrib-bayesnet.dist
- python311Packages.sphinxcontrib-tikz
- python311Packages.sphinxcontrib-tikz.dist
- python311Packages.torchWithRocm
- python311Packages.torchWithRocm.cxxdev
- python311Packages.torchWithRocm.dev
- python311Packages.torchWithRocm.dist
- python311Packages.torchWithRocm.lib
- python312Packages.cysignals
- python312Packages.cysignals.dist
- python312Packages.dot2tex
- python312Packages.dot2tex.dist
- python312Packages.fpylll
- python312Packages.fpylll.dist
- python312Packages.primecountpy
- python312Packages.primecountpy.dist
- python312Packages.pylatex
- python312Packages.pylatex.dist
- python312Packages.pypandoc
- python312Packages.pypandoc.dist
- python312Packages.radian
- python312Packages.radian.dist
- python312Packages.rchitect
- python312Packages.rchitect.dist
- python312Packages.rivet
- qmk
- qmk.dist
- quarto
- rocmPackages.migraphx (rocmPackages_5.migraphx)
- rocmPackages.miopen (rocmPackages.miopen-hip ,rocmPackages_5.miopen ,rocmPackages_5.miopen-hip)
- rocmPackages.miopen-opencl (rocmPackages_5.miopen-opencl)
- rocmPackages.miopengemm (rocmPackages_5.miopengemm)
- rocmPackages.miopengemm.doc (rocmPackages_5.miopengemm.doc)
- rocmPackages.rocdbgapi (rocmPackages_5.rocdbgapi)
- rocmPackages.rocdbgapi.doc (rocmPackages_5.rocdbgapi.doc)
- rocmPackages.rocr-debug-agent (rocmPackages_5.rocr-debug-agent)
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sagetex.tex
- sherpa
- singular
- skribilo
- solfege
- spark (spark3 ,spark_3_5)
- spark_3_3
- spark_3_4
- sympow
- tang
- tang.man
- tests.nixpkgs-check-by-name
- tests.pkg-config.defaultPkgConfigPackages.libR
- texliveBasic
- texliveBasic.info (texliveBookPub.info ,texliveConTeXt.info ,texliveMinimal.info ,texliveSmall.info)
- texliveBasic.man
- texliveBookPub
- texliveBookPub.man
- texliveConTeXt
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
- texliveMinimal.man
- texliveSmall
- texliveSmall.man
- texliveTeTeX
- texliveTeTeX.info
- texliveTeTeX.man
- texmacs
- thepeg
- therion
- tinygo
- vimPlugins.openscad-nvim
- wayback-machine-archiver
- wayback-machine-archiver.dist
- yosys-bluespec
- zathura
- zettlr

Most of the failed packages are failing before this PR, but there are 2 related failures:
2 new failures
auctex: ! LaTeX Error: File `etoolbox.sty' not found.
```
(/nix/store/w2v6sxxhrxkvh631ln5n8c5fgki372vg-texlive-2023-env-texmfdist/tex/lat
ex/hyperref/nameref.sty
(/nix/store/w2v6sxxhrxkvh631ln5n8c5fgki372vg-texlive-2023-env-texmfdist/tex/lat
ex/refcount/refcount.sty)
(/nix/store/w2v6sxxhrxkvh631ln5n8c5fgki372vg-texlive-2023-env-texmfdist/tex/gen
eric/gettitlestring/gettitlestring.sty
(/nix/store/w2v6sxxhrxkvh631ln5n8c5fgki372vg-texlive-2023-env-texmfdist/tex/lat
ex/kvoptions/kvoptions.sty)))

! LaTeX Error: File `etoolbox.sty' not found.

Type X to quit or <RETURN> to proceed,
or enter new name. (Default extension: sty)

Enter file name: 
! Emergency stop.
<read *> 
         
l.119 \def
          \Hy@Error{\PackageError{hyperref}}^^M
!  ==> Fatal error occurred, no output PDF file produced!
Transcript written on preview.log.
make[1]: *** [Makefile:91: preview.pdf] Error 1
make[1]: Leaving directory '/build/auctex-13.2/latex'
make: *** [Makefile:244: texmf] Error 2
```
blahtexml
```
(/nix/store/l5zf0aw83hlp5yil43126v7l1b1h6ncx-texlive-2023-env-texmfdist/tex/lat
ex/epstopdf-pkg/epstopdf-base.sty
(/nix/store/l5zf0aw83hlp5yil43126v7l1b1h6ncx-texlive-2023-env-texmfdist/tex/lat
ex/latexconfig/epstopdf-sys.cfg))
! Argument of <C2> has an extra }.
<inserted text> 
                \par 
l.55 \section{Introduction}
                           
? 
! Emergency stop.
<inserted text> 
                \par 
l.55 \section{Introduction}
                           
!  ==> Fatal error occurred, no output PDF file produced!
Transcript written on manual.log.
make: *** [makefile:139: Documentation/manual.pdf] Error 1
```
