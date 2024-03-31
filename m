From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: haskell.compiler.ghc<X><Y><Z> for GHC X.Y.Z (latest major versions)
Date: Sun, 31 Mar 2024 03:17:36 +0000
Message-ID: <300085.c2028539785@nixpkgs.nixlore.dev>
In-Reply-To: <300085@nixpkgs.nixlore.dev>
References: <300085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300085#issuecomment-2028539785
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9.6.4 is only present on unstable, currently.
And I'd recommend deleting whatever channels you have and pinning them to your config flake inputs (via the `nix.nixPath` option), which would avoid bitrotted channels while still allowing you to use `<nixpkgs>`.
