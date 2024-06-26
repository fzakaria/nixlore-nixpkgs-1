From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.awkward: 2.6.5 -> 2.6.6
Date: Wed, 26 Jun 2024 22:39:59 +0000
Message-ID: <322748.c2192734799@nixpkgs.nixlore.dev>
In-Reply-To: <322748@nixpkgs.nixlore.dev>
References: <322748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322748#issuecomment-2192734799
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a hash mismatch in `jaxlib`.
```
error: hash mismatch in fixed-output derivation '/nix/store/gg7xqf61a8w3f46awnyhcizf9iqnal7h-bazel-build-jaxlib-0.4.28-deps.tar.gz.drv':
         specified: sha256-R1TIIyyyLlDqAlUkuhJhtyTxZMra2q5S/jX0OCInsEQ=
            got:    sha256-R5Bm+0GYN1zJ1aEUBW76907MxYKAIawHHJoIb1RdsKE=
```
