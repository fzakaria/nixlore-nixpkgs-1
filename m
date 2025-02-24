From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.haskell.compiler.*: unable to install any compiler that is newer than ghc948
Date: Mon, 24 Feb 2025 17:41:40 +0000
Message-ID: <382735.c2679204534@nixpkgs.nixlore.dev>
In-Reply-To: <382735@nixpkgs.nixlore.dev>
References: <382735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382735#issuecomment-2679204534
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just exchange wherever you use `pkgsStatic.haskellPackages` for `pkgsStatic.haskell.packages.native-bignum.ghc96` which is the equivalent for 9.6.*.
