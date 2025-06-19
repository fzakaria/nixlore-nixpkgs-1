From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: reorder and tidy build process
Date: Thu, 19 Jun 2025 00:30:15 +0000
Message-ID: <370888.c2986128275@nixpkgs.nixlore.dev>
In-Reply-To: <370888@nixpkgs.nixlore.dev>
References: <370888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370888#issuecomment-2986128275
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370888 --package gitSVN --package nixosTests.gitdaemon --package git.passthru.tests.withInstallCheck --package git --package gitFull --package gitMinimal.passthru.tests.withInstallCheck --package gitSVN.passthru.tests.withInstallCheck --package tests.fetchgit --package git-doc --package gitMinimal --package gitFull.passthru.tests.withInstallCheck --package nixosTests.buildbot`
Commit: `ec85d0a7c9522a4627b327706788660445521875`

---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- nixosTests.buildbot
- nixosTests.gitdaemon

  :white_check_mark: 21 packages built:

- git
- git-doc (git-doc.debug, git-doc.doc, gitFull.doc)
- git.debug (git.debug.debug, git.debug.doc)
- git.doc (git.doc.debug, git.doc.doc)
- gitFull
- gitFull.debug (gitFull.debug.debug, gitFull.debug.doc)
- gitMinimal
- gitMinimal.debug (gitMinimal.debug.debug)
- gitSVN
- gitSVN.debug (gitSVN.debug.debug, gitSVN.debug.doc)
- gitSVN.doc (gitSVN.doc.debug, gitSVN.doc.doc)
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
