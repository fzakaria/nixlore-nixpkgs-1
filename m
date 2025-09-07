From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc902: remove at 9.0.2
Date: Sun, 07 Sep 2025 09:25:23 +0000
Message-ID: <381265.c3263617339@nixpkgs.nixlore.dev>
In-Reply-To: <381265@nixpkgs.nixlore.dev>
References: <381265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381265#issuecomment-3263617339
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on master after the drop for GHC 8.6.5 / powerpc was merged.

Incorporated @emilazy's fixup from https://github.com/NixOS/nixpkgs/pull/440794/commits/8267f5b96d2b021d8bf56e9175058a1ce53fb736, but also went beyond that in `pkgs/development/compilers/ghc/common-make-native-bignum.nix` - more of the conditions are not required anymore, because 8.10.7 is built in a different file anyway, so 9.0 was the lowest version there.

Also added the alias to throw.
