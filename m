From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkpointBuildTools.prepareCheckpointBuild: stop at `installPhase`
Date: Thu, 14 Mar 2024 07:33:05 +0000
Message-ID: <295594.c1996739380@nixpkgs.nixlore.dev>
In-Reply-To: <295594@nixpkgs.nixlore.dev>
References: <295594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295594#issuecomment-1996739380
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 295594` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built:

- hello (tests.config.allowPkgsInPermittedInsecurePackages)
- tests.checkpointBuildTools
- tests.pkgs-lib
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.testers.testBuildFailure.helloDoesNotFail
- tests.trivial-builders.concat
- tests.trivial-builders.linkFarm
- tests.trivial-builders.references
- tests.trivial-builders.writeShellApplication
- tests.trivial-builders.writeStringReferencesToFile
