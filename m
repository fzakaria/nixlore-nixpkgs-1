From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Wed, 29 Jan 2025 19:55:17 +0000
Message-ID: <371032.c2622706911@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2622706911
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it will have riscv arch support

_Native_ riscv64 support in nixpkgs for GHC is planned, but will take some time. Upstream doesn't publish bindists for that platform, so we need to produce our own bootstrap. We can hopefully bootstrap from cross compiled GHC 9.4.8 (which already works), but there are still some unsolved questions w.r.t. infrastructure and policy. You should already be able to use the native riscv64 backend as a cross compiler in nixos-unstable.
