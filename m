From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpm: 4.20.0 -> 4.20.1
Date: Sun, 09 Mar 2025 10:44:16 +0000
Message-ID: <383538.c2708791684@nixpkgs.nixlore.dev>
In-Reply-To: <383538@nixpkgs.nixlore.dev>
References: <383538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383538#issuecomment-2708791684
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 383538`

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.osc
- python312Packages.osc.dist
- python313Packages.osc
- python313Packages.osc.dist

  :x: 7 packages failed to build:

- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.testers.testEqualContents.unequalExe
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories

  :white_check_mark: 48 packages built:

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
- dtrx
- dtrx.dist
- epm
- libmodulemd
- libmodulemd.bin
- libmodulemd.dev
- libmodulemd.devdoc
- libmodulemd.man
- libmodulemd.py (python312Packages.libmodulemd, python312Packages.libmodulemd.bin, python312Packages.libmodulemd.dev, python312Packages.libmodulemd.devdoc, python312Packages.libmodulemd.man, python312Packages.libmodulemd.py)
- rpm (python312Packages.rpm)
- rpm.man (python312Packages.rpm.man)
- python313Packages.libmodulemd (python313Packages.libmodulemd.bin, python313Packages.libmodulemd.dev, python313Packages.libmodulemd.devdoc, python313Packages.libmodulemd.man, python313Packages.libmodulemd.py)
- python313Packages.rpm
- python313Packages.rpm.man
- rpmextract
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
