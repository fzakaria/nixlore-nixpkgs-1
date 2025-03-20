From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netpbm: Unbreak on macOS and unblock NixOS tests on macOS
Date: Thu, 20 Mar 2025 16:43:24 +0000
Message-ID: <391581.c2741075243@nixpkgs.nixlore.dev>
In-Reply-To: <391581@nixpkgs.nixlore.dev>
References: <391581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391581#issuecomment-2741075243
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391581`

---
### `aarch64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- conglomerate
- frescobaldi
- frescobaldi.dist

  :x: 75 packages failed to build:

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
- rep (kakounePlugins.rep)
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- manga-cli
- nhentai
- nhentai.dist
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- oobicpl
- paperless-ngx
- pdfarranger
- pdfarranger.dist
- python312Packages.jianpu-ly
- python312Packages.jianpu-ly.dist
- python313Packages.img2pdf
- python313Packages.img2pdf.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf.dist
- sage
- sageWithDoc
- singular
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
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.references
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- xplanet

  :white_check_mark: 10 packages built:

- latex2html
- netpbm
- netpbm.bin
- netpbm.dev
- pnglatex (python312Packages.pnglatex)
- pnglatex.dist (python312Packages.pnglatex.dist)
- python313Packages.pnglatex
- python313Packages.pnglatex.dist
- sng
- sng.man
