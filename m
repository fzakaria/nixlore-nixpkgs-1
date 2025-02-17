From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.haskell.compiler.*: unable to install any compiler that is newer than ghc948
Date: Mon, 17 Feb 2025 05:27:05 +0000
Message-ID: <382735.c2662092553@nixpkgs.nixlore.dev>
In-Reply-To: <382735@nixpkgs.nixlore.dev>
References: <382735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382735#issuecomment-2662092553
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you need a GHC compiler that is capable of building statically linked executables or a statically linked GHC compiler (that would also produce static executables).

buildPackages.haskell.compiler.ghc966 would give you the former, pkgs.haskell.compiler.ghc966 the latter (which probably would not work even with the assert elided).
