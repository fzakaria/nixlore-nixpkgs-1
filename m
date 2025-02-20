From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.haskell.compiler.*: unable to install any compiler that is newer than ghc948
Date: Thu, 20 Feb 2025 10:57:45 +0000
Message-ID: <382735.c2671154419@nixpkgs.nixlore.dev>
In-Reply-To: <382735@nixpkgs.nixlore.dev>
References: <382735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382735#issuecomment-2671154419
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that's not possible.

Maybe let's circle back, what are you actually trying to do? Your example in the original report is you trying to have a GHC for building static executables in an interactive which `pkgsStatic.buildPackages.haskell.compiler.ghc966` would give you. Now it seems like you are trying to build some package?
