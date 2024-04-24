From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] testers: add more parameters, add testVersion to my maintained packages
Date: Wed, 24 Apr 2024 09:39:25 +0000
Message-ID: <306307.rc1577600120@nixpkgs.nixlore.dev>
In-Reply-To: <306307.rc1576539197@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev> <306307.rc1576539197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307#discussion_r1577600120
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix

> Testing testers, huh?

Sounds unnecessarily meta, but testers, tend to become more complicated over time, like most other code. Especially false successes need to be caught by tester tests. With [`testBuildFailure`](https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailure), you can check that they fail as they should.

> where

`pkgs/build-support/testers/test/default.nix`

`nix-build -A tests.testers`
