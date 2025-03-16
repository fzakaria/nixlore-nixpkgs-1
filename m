From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Git: 2.48.1 -> 2.49.0
Date: Sun, 16 Mar 2025 18:09:27 +0000
Message-ID: <385402.c2727572423@nixpkgs.nixlore.dev>
In-Reply-To: <385402@nixpkgs.nixlore.dev>
References: <385402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385402#issuecomment-2727572423
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 385402 --package git.passthru.tests --package gitSVN.passthru.tests --package git --package gitFull.passthru.tests --package gitMinimal --package nixosTests.gitdaemon --package gitMinimal.passthru.tests`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- git.passthru.tests.buildbot-integration

  :white_check_mark: 1 test built:

- nixosTests.gitdaemon

  :white_check_mark: 20 packages built:

- git
- git.debug (git.debug.debug, git.debug.doc)
- git.doc (git.doc.debug, git.doc.doc)
- git.passthru.tests.dumb-http-signed-tag
- git.passthru.tests.leave-git
- git.passthru.tests.simple
- git.passthru.tests.sparseCheckout
- git.passthru.tests.sparseCheckoutNonConeMode
- git.passthru.tests.submodule-deep
- git.passthru.tests.submodule-leave-git
- git.passthru.tests.submodule-leave-git-deep
- git.passthru.tests.submodule-simple
- gitFull.passthru.tests.withInstallCheck
- gitFull.passthru.tests.withInstallCheck.debug (gitFull.passthru.tests.withInstallCheck.debug.debug, gitFull.passthru.tests.withInstallCheck.debug.doc)
- gitFull.passthru.tests.withInstallCheck.doc (gitFull.passthru.tests.withInstallCheck.doc.debug, gitFull.passthru.tests.withInstallCheck.doc.doc)
- gitMinimal
- gitMinimal.debug (gitMinimal.debug.debug)
- gitSVN.passthru.tests.withInstallCheck
- gitSVN.passthru.tests.withInstallCheck.debug (gitSVN.passthru.tests.withInstallCheck.debug.debug, gitSVN.passthru.tests.withInstallCheck.debug.doc)
- gitSVN.passthru.tests.withInstallCheck.doc (gitSVN.passthru.tests.withInstallCheck.doc.debug, gitSVN.passthru.tests.withInstallCheck.doc.doc)
