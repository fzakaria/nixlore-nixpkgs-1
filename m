From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haskell.compiler: stop reliance on LLVM 6 & 7; haskell.compiler.ghc884: remove at 8.8.4; llvmPackages_7: remove at 7.1.0
Date: Thu, 30 Nov 2023 10:52:35 +0000
Message-ID: <268509.c1833523436@nixpkgs.nixlore.dev>
In-Reply-To: <268509@nixpkgs.nixlore.dev>
References: <268509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268509#issuecomment-1833523436
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @amjoseph-nixpkgs for GHC 8.6.5 changes

I have no objections.

The contraption I hacked together to use ancient (gentoo?) powerpc64le binaries to bootstrap ghc just isn't sustainable.

We need to invest in being able to cross-compile ghc (i.e. build a `build!=(host==target)` compiler).  Any other strategy for non-x86_64/aarch64 platforms isn't a good use of resources in the long run.
