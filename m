From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello: 2.12.1 -> 2.12.2
Date: Wed, 21 May 2025 18:19:27 +0000
Message-ID: <409463.c2898843710@nixpkgs.nixlore.dev>
In-Reply-To: <409463@nixpkgs.nixlore.dev>
References: <409463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409463#issuecomment-2898843710
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409463`

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/15169381638

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.hardeningFlags-clang.stackClashProtectionExplicitEnabled

  :x: 1 package failed to build:

- tests.checkpointBuildTools

  :white_check_mark: 19 packages built:

- hello (tests.config.allowPkgsInPermittedInsecurePackages)
- tests.devShellTools.nixos
- tests.devShellTools.unstructuredDerivationInputEnv
- tests.devShellTools.valueToString
- tests.hardeningFlags-clang.stackClashProtectionExplicitDisabled
- tests.hardeningFlags-clang.stackClashProtectionStdenvUnsupp
- tests.hardeningFlags.stackClashProtectionExplicitDisabled (tests.hardeningFlags-gcc.stackClashProtectionExplicitDisabled)
- tests.hardeningFlags.stackClashProtectionExplicitEnabled (tests.hardeningFlags-gcc.stackClashProtectionExplicitEnabled)
- tests.hardeningFlags.stackClashProtectionStdenvUnsupp (tests.hardeningFlags-gcc.stackClashProtectionStdenvUnsupp)
- tests.pkgs-lib
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.testers.testBuildFailure.helloDoesNotFail
- tests.trivial-builders.concat
- tests.trivial-builders.linkFarm
- tests.trivial-builders.references
- tests.trivial-builders.writeClosure-union
- tests.trivial-builders.writeShellApplication
- tests.trivial-builders.writeStringReferencesToFile

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- tests.checkpointBuildTools
- tests.devShellTools.nixos
- tests.hardeningFlags-clang.pacRetExplicitEnabled
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- tests.trivial-builders.writeShellApplication

  :white_check_mark: 14 packages built:

- hello (tests.config.allowPkgsInPermittedInsecurePackages)
- tests.devShellTools.unstructuredDerivationInputEnv
- tests.devShellTools.valueToString
- tests.hardeningFlags-clang.allExplicitDisabledPacRet
- tests.hardeningFlags-clang.pacRetExplicitDisabled
- tests.hardeningFlags.allExplicitDisabledPacRet (tests.hardeningFlags-gcc.allExplicitDisabledPacRet)
- tests.hardeningFlags.pacRetExplicitDisabled (tests.hardeningFlags-gcc.pacRetExplicitDisabled)
- tests.hardeningFlags.pacRetExplicitEnabled (tests.hardeningFlags-gcc.pacRetExplicitEnabled)
- tests.pkgs-lib
- tests.testers.testBuildFailure.helloDoesNotFail
- tests.trivial-builders.concat
- tests.trivial-builders.linkFarm
- tests.trivial-builders.writeClosure-union
- tests.trivial-builders.writeStringReferencesToFile

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- tests.checkpointBuildTools

  :white_check_mark: 10 packages built:

- hello (tests.config.allowPkgsInPermittedInsecurePackages)
- tests.devShellTools.unstructuredDerivationInputEnv
- tests.devShellTools.valueToString
- tests.pkgs-lib
- tests.testers.testBuildFailure.helloDoesNotFail
- tests.trivial-builders.concat
- tests.trivial-builders.linkFarm
- tests.trivial-builders.writeClosure-union
- tests.trivial-builders.writeShellApplication
- tests.trivial-builders.writeStringReferencesToFile

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.checkpointBuildTools

  :white_check_mark: 10 packages built:

- hello (tests.config.allowPkgsInPermittedInsecurePackages)
- tests.devShellTools.unstructuredDerivationInputEnv
- tests.devShellTools.valueToString
- tests.pkgs-lib
- tests.testers.testBuildFailure.helloDoesNotFail
- tests.trivial-builders.concat
- tests.trivial-builders.linkFarm
- tests.trivial-builders.writeClosure-union
- tests.trivial-builders.writeShellApplication
- tests.trivial-builders.writeStringReferencesToFile
