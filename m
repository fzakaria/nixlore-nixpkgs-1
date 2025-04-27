From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffstat: 1.67 -> 1.68
Date: Sun, 27 Apr 2025 07:14:58 +0000
Message-ID: <402209.c2833253134@nixpkgs.nixlore.dev>
In-Reply-To: <402209@nixpkgs.nixlore.dev>
References: <402209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402209#issuecomment-2833253134
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 402209`

---
### `x86_64-linux`

  :fast_forward: 29 packages marked as broken and skipped:

- arrayfire
- colmap
- colmapWithCuda
- cudaPackages_11.cuda-samples
- emulationstation
- emulationstation-de
- forge
- freeimage
- gamecube-tools
- perceptualdiff
- pgf_graphics
- posterazor
- rucksack
- slade
- sladeUnstable
- tests.cuda.cudaPackages_11.cuda-samples
- tests.cuda.cudaPackages_11_0.cuda-samples
- tests.cuda.cudaPackages_11_1.cuda-samples
- tests.cuda.cudaPackages_11_2.cuda-samples
- tests.cuda.cudaPackages_11_3.cuda-samples
- tests.cuda.cudaPackages_11_4.cuda-samples
- tests.cuda.cudaPackages_11_5.cuda-samples
- tests.cuda.cudaPackages_11_6.cuda-samples
- tests.cuda.cudaPackages_11_8.cuda-samples
- tests.cuda.cudaPackages_12_0.cuda-samples
- tests.cuda.cudaPackages_12_1.cuda-samples
- tests.cuda.cudaPackages_12_2.cuda-samples
- tests.cuda.cudaPackages_12_3.cuda-samples
- trenchbroom

  :x: 4 packages failed to build:

- bombono
- python313Packages.guestfs
- python313Packages.guestfs.dist
- tests.testers.testEqualContents.unequalExe

  :white_check_mark: 71 packages built:

- airgeddon
- bootiso
- ccze
- cdrkit
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- code-server
- devede
- devede.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- diffstat
- distrobuilder
- gnome-boxes
- hollywood
- hot-resize
- hydra
- hydra.doc
- jxrlib
- libguestfs
- libguestfs.guestfsd
- lxd-lts
- nbdkit
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.osc
- python312Packages.osc.dist
- python313Packages.osc
- python313Packages.osc.dist
- quilt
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
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- ucspi-tcp
- vagrant
- virt-v2v
- vmctl
- wimlib
- woeusb
- zpool-auto-expand-partitions
