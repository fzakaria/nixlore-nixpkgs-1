From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: haskellPackages.atto-lisp
Date: Sat, 24 Aug 2024 05:07:12 +0000
Message-ID: <334119.c2308105369@nixpkgs.nixlore.dev>
In-Reply-To: <334119@nixpkgs.nixlore.dev>
References: <334119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334119#issuecomment-2308105369
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`atto-lisp` is on Hackage, so the general process for taking over a package on Hackage is outlined in https://wiki.haskell.org/Taking_over_a_package.

If you absolutely need this in Nixpkgs as soon as possible, then while you're waking for the takeover process, you could also send a patch for the package to the `haskell-updates` branch in Nixpkgs.  Look for calls to `fetchpatch` in `pkgs/development/haskell-modules/configuration-common.nix`  for examples of what this looks like.
