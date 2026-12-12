From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 341 -> 342
Date: Sat, 12 Dec 2026 10:34:53 +0000
Message-ID: <601234.c7650032394@nixpkgs.nixlore.dev>
In-Reply-To: <601234@nixpkgs.nixlore.dev>
References: <601234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601234#issuecomment-7650032394
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601234`
Commit: `f5afdcd0082a7be35d5b7721e91ba88658eb3f81`

---
### `x86_64-linux`

  ⏩ 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.yaml
- tests.writers.data.toml

  ✅ 32 packages built:

- diffoscopeMinimal
- tests.replaceVars.replaceVars.succeeds
- tests.substitute.legacyString
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleReplace
- tests.testers.testEqualContents.emptyFileAndDir
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.equalDir
- tests.replaceVars.replaceVarsWith.succeeds
- tests.substitute.legacyVar
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.substitute.legacySingleArg
- tests.testers.testEqualContents.unequalExe
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.testers.testEqualContents.unequalExeInDir
- tests.substitute.substitutions
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- diffoscope
- tests.dotnet.final-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
