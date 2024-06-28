From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jaxlib: fix bazel hash
Date: Fri, 28 Jun 2024 18:15:32 +0000
Message-ID: <321559.c2197421272@nixpkgs.nixlore.dev>
In-Reply-To: <321559@nixpkgs.nixlore.dev>
References: <321559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321559#issuecomment-2197421272
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't you think we should revert this PR ?
Locally I got:

```
bazel-build-jaxlib> installPhase completed in 1 minutes 7 seconds
error: hash mismatch in fixed-output derivation '/nix/store/l1maq7336n7zzpsv8y17kbnczxmdkwhx-bazel-build-jaxlib-0.4.28-deps.tar.gz.drv':
         specified: sha256-R1TIIyyyLlDqAlUkuhJhtyTxZMra2q5S/jX0OCInsEQ=
            got:    sha256-R5Bm+0GYN1zJ1aEUBW76907MxYKAIawHHJoIb1RdsKE=
error: 1 dependencies of derivation '/nix/store/vink8rps5x1bjqgk1x0vwxj170y5m3xa-bazel-build-jaxlib-0.4.28.drv' failed to build
```
