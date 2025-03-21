From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbigkit: fix darwin compile and link
Date: Fri, 21 Mar 2025 12:01:00 +0000
Message-ID: <390602.c2743169434@nixpkgs.nixlore.dev>
In-Reply-To: <390602@nixpkgs.nixlore.dev>
References: <390602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390602#issuecomment-2743169434
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390602`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- denemo
- pfstools
- pfstools.dev
- pfstools.man
- spring
- springLobby

  :x: 1 package failed to build:

- tests.testers.testEqualContents.unequalExe

  :white_check_mark: 119 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- auto-multiple-choice
- bicgl
- bicpl
- canon-cups-ufr2
- cantor (libsForQt5.cantor, plasma5Packages.cantor)
- clevis
- clevis.man
- conglomerate
- cqrlog
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- disorderfs
- dosbox-x
- ezminc
- fbcat
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- fped
- frescobaldi
- frescobaldi.dist
- geeqie
- hylafaxplus
- img2pdf (python312Packages.img2pdf)
- img2pdf.dist (python312Packages.img2pdf.dist)
- jbigkit
- rep (kakounePlugins.rep)
- kstars
- labplot
- latex2html
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- luksmeta
- manga-cli
- mpvScripts.convert
- mup
- netpbm
- netpbm.bin
- netpbm.dev
- nhentai
- nhentai.dist
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- oobicpl
- paperless-ngx
- pcb
- pdfarranger
- pdfarranger.dist
- pnglatex (python312Packages.pnglatex)
- pnglatex.dist (python312Packages.pnglatex.dist)
- polymake
- protontricks
- protontricks.dist
- python312Packages.jianpu-ly
- python312Packages.jianpu-ly.dist
- python313Packages.img2pdf
- python313Packages.img2pdf.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf.dist
- python313Packages.pnglatex
- python313Packages.pnglatex.dist
- sage
- sageWithDoc
- singular
- sng
- sng.man
- solfege
- splix
- steamtinkerlaunch
- steamtinkerlaunch.steamcompattool
- tang
- tang.man
- tests.devShellTools.nixos
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.references
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tuxpaint
- xplanet
- yad

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- denemo
- pfstools
- pfstools.dev
- pfstools.man

  :x: 3 packages failed to build:

- cantor (libsForQt5.cantor, plasma5Packages.cantor)
- labplot
- tests.testers.testEqualContents.unequalExe

  :white_check_mark: 112 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- auto-multiple-choice
- bicgl
- bicpl
- canon-cups-ufr2
- clevis
- clevis.man
- conglomerate
- cqrlog
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- disorderfs
- dosbox-x
- ezminc
- fbcat
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- fped
- frescobaldi
- frescobaldi.dist
- geeqie
- hylafaxplus
- img2pdf (python312Packages.img2pdf)
- img2pdf.dist (python312Packages.img2pdf.dist)
- jbigkit
- rep (kakounePlugins.rep)
- kstars
- latex2html
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- luksmeta
- manga-cli
- mpvScripts.convert
- mup
- netpbm
- netpbm.bin
- netpbm.dev
- nhentai
- nhentai.dist
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- oobicpl
- paperless-ngx
- pcb
- pdfarranger
- pdfarranger.dist
- pnglatex (python312Packages.pnglatex)
- pnglatex.dist (python312Packages.pnglatex.dist)
- polymake
- python312Packages.jianpu-ly
- python312Packages.jianpu-ly.dist
- python313Packages.img2pdf
- python313Packages.img2pdf.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf.dist
- python313Packages.pnglatex
- python313Packages.pnglatex.dist
- sage
- sageWithDoc
- singular
- sng
- sng.man
- solfege
- splix
- steamtinkerlaunch
- steamtinkerlaunch.steamcompattool
- tang
- tang.man
- tests.devShellTools.nixos
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.references
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tuxpaint
- xplanet
- yad

---
### `x86_64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- conglomerate
- frescobaldi
- frescobaldi.dist

  :x: 15 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man
- paperless-ngx
- singular
- tests.devShellTools.nixos
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.testers.testEqualContents.unequalExe
- tests.trivial-builders.references
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing

  :white_check_mark: 69 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- auto-multiple-choice
- bicgl
- bicpl
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- img2pdf (python312Packages.img2pdf)
- img2pdf.dist (python312Packages.img2pdf.dist)
- jbigkit
- rep (kakounePlugins.rep)
- latex2html
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- manga-cli
- netpbm
- netpbm.bin
- netpbm.dev
- nhentai
- nhentai.dist
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- oobicpl
- pdfarranger
- pdfarranger.dist
- pnglatex (python312Packages.pnglatex)
- pnglatex.dist (python312Packages.pnglatex.dist)
- python312Packages.jianpu-ly
- python312Packages.jianpu-ly.dist
- python313Packages.img2pdf
- python313Packages.img2pdf.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf.dist
- python313Packages.pnglatex
- python313Packages.pnglatex.dist
- sng
- sng.man
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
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
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- xplanet

---
### `aarch64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- conglomerate
- frescobaldi
- frescobaldi.dist

  :x: 14 packages failed to build:

- sage
- sageWithDoc
- singular
- tests.devShellTools.nixos
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.testers.testEqualContents.unequalExe
- tests.trivial-builders.references
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories

  :white_check_mark: 72 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- auto-multiple-choice
- bicgl
- bicpl
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- img2pdf (python312Packages.img2pdf)
- img2pdf.dist (python312Packages.img2pdf.dist)
- jbigkit
- rep (kakounePlugins.rep)
- latex2html
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- manga-cli
- netpbm
- netpbm.bin
- netpbm.dev
- nhentai
- nhentai.dist
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- oobicpl
- paperless-ngx
- pdfarranger
- pdfarranger.dist
- pnglatex (python312Packages.pnglatex)
- pnglatex.dist (python312Packages.pnglatex.dist)
- python312Packages.jianpu-ly
- python312Packages.jianpu-ly.dist
- python313Packages.img2pdf
- python313Packages.img2pdf.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf.dist
- python313Packages.pnglatex
- python313Packages.pnglatex.dist
- sng
- sng.man
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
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
- tests.testers.testEqualContents.unequalExeInDir
- xplanet
