From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Wed, 08 Jan 2025 22:51:36 +0000
Message-ID: <371337.c2578830648@nixpkgs.nixlore.dev>
In-Reply-To: <371337@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#issuecomment-2578830648
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371337`

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.without-fallback
- tests.replaceVars.replaceVars-fails-in-build-phase
- tests.replaceVars.replaceVars-fails-in-check-phase
- tests.replaceVars.replaceVars-fails-in-check-phase-with-exemption
- tests.replaceVars.replaceVars-fails-on-directory
- tests.testers.hasPkgConfigModules.miniz-versions-mismatch
- tests.testers.hasPkgConfigModules.zlib-does-not-have-ylib
- tests.testers.lycheeLinkCheck.fail
- tests.testers.lycheeLinkCheck.fail-emptyDirectory
- tests.testers.shellcheck.example-dir
- tests.testers.shellcheck.example-file
- tests.testers.testBuildFailure.happy
- tests.testers.testBuildFailure.happyStructuredAttrs
- tests.testers.testBuildFailure.helloDoesNotFail
- tests.testers.testBuildFailure.multiOutput
- tests.testers.testBuildFailure.multiOutputStructuredAttrs
- tests.testers.testBuildFailure.sideEffectStructuredAttrs
- tests.testers.testBuildFailure.sideEffects
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
