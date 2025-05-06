From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netpbm: 11.9.3 -> 11.10.2
Date: Tue, 06 May 2025 17:25:51 +0000
Message-ID: <398578.c2855377279@nixpkgs.nixlore.dev>
In-Reply-To: <398578@nixpkgs.nixlore.dev>
References: <398578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398578#issuecomment-2855377279
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 398578`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- pfstools
- pfstools.dev
- pfstools.man

  :x: 7 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man
- tests.devShellTools.nixos
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.testers.testEqualContents.unequalExe

  :white_check_mark: 87 packages built:

- auto-multiple-choice
- bicgl
- bicpl
- cantor (libsForQt5.cantor, plasma5Packages.cantor)
- conglomerate
- cqrlog
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- dosbox-x
- ezminc
- fbcat
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- fped
- geeqie
- img2pdf (python312Packages.img2pdf)
- img2pdf.dist (python312Packages.img2pdf.dist)
- kstars
- labplot
- latex2html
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
- paperless-ngx
- paperless-ngx.dist
- pcb
- pdfarranger
- pdfarranger.dist
- pnglatex (python312Packages.pnglatex)
- pnglatex.dist (python312Packages.pnglatex.dist)
- polymake
- protontricks
- protontricks.dist
- python313Packages.img2pdf
- python313Packages.img2pdf.dist
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf.dist
- python313Packages.pnglatex
- python313Packages.pnglatex.dist
- sage
- sageWithDoc
- singular
- sng
- sng.man
- steamtinkerlaunch
- steamtinkerlaunch.steamcompattool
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
