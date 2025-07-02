From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils-unwrapped-all-targets: fix build on Darwin
Date: Wed, 02 Jul 2025 18:20:35 +0000
Message-ID: <421722.c3028890169@nixpkgs.nixlore.dev>
In-Reply-To: <421722@nixpkgs.nixlore.dev>
References: <421722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421722#issuecomment-3028890169
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421722`
Commit: `5c31e45173774a63f265650dfb66c06bd8e7c773`

---
### `aarch64-darwin`

  :x: 48 packages failed to build:

- binutils-unwrapped-all-targets
- binutils-unwrapped-all-targets.dev
- binutils-unwrapped-all-targets.info
- binutils-unwrapped-all-targets.lib
- binutils-unwrapped-all-targets.man
- cargo-bolero
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- gtkgnutella
- libbfd
- libopcodes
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
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- vengi-tools

---

Error logs: `aarch64-darwin`

binutils-unwrapped-all-targets
<pre>libtool: install: warning: `../bfd/libbfd.la' has not been installed in `/nix/store/skic9mi28zzhnqb676kgvrva497md8q2-binutils-2.44/arm64-apple-darwin/xscale-unknown-linux-gnu/lib'
libtool: install: /nix/store/bcdc67d3d3jkbl35ccxmvyan5kmic9lc-coreutils-9.7/bin/install -c .libs/as-new /nix/store/skic9mi28zzhnqb676kgvrva497md8q2-binutils-2.44/bin/xscale-unknown-linux-gnu-as
make: Leaving directory '/private/tmp/nix-build-binutils-2.44.drv-3/build-xscale-unknown-linux-gnu/gas'
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-binutils-2.44.drv-3/ in /nix/store/skic9mi28zzhnqb676kgvrva497md8q2-binutils-2.44...
patching script interpreter paths in /nix/store/skic9mi28zzhnqb676kgvrva497md8q2-binutils-2.44
stripping (with command strip and flags -S) in  /nix/store/skic9mi28zzhnqb676kgvrva497md8q2-binutils-2.44/bin
checking for references to /private/tmp/nix-build-binutils-2.44.drv-3/ in /nix/store/lhnag1r3v7fmnxhn7wzy54vxr8akapvs-binutils-2.44-info...
patching script interpreter paths in /nix/store/lhnag1r3v7fmnxhn7wzy54vxr8akapvs-binutils-2.44-info
checking for references to /private/tmp/nix-build-binutils-2.44.drv-3/ in /nix/store/bkwdv3zhi8b1fgj1h72pyiz326g38clw-binutils-2.44-man...
gzipping man pages under /nix/store/bkwdv3zhi8b1fgj1h72pyiz326g38clw-binutils-2.44-man/share/man/
patching script interpreter paths in /nix/store/bkwdv3zhi8b1fgj1h72pyiz326g38clw-binutils-2.44-man
checking for references to /private/tmp/nix-build-binutils-2.44.drv-3/ in /nix/store/8isiiv3bwzj7viyavn4hcmrwdw9bav7s-binutils-2.44-dev...
patching script interpreter paths in /nix/store/8isiiv3bwzj7viyavn4hcmrwdw9bav7s-binutils-2.44-dev
checking for references to /private/tmp/nix-build-binutils-2.44.drv-3/ in /nix/store/bndqxm53g3pf960a0x3yivvihxv5q5m2-binutils-2.44-lib...
patching script interpreter paths in /nix/store/bndqxm53g3pf960a0x3yivvihxv5q5m2-binutils-2.44-lib
stripping (with command strip and flags -S) in  /nix/store/bndqxm53g3pf960a0x3yivvihxv5q5m2-binutils-2.44-lib/lib
ERROR: noBrokenSymlinks: the symlink /nix/store/skic9mi28zzhnqb676kgvrva497md8q2-binutils-2.44/bin/as points to a missing target: /nix/store/skic9mi28zzhnqb676kgvrva497md8q2-binutils-2.44/bin/arm64-apple-darwin-as
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>
