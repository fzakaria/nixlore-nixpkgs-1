From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Sat, 05 Apr 2025 11:51:01 +0000
Message-ID: <391950.c2780681151@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#issuecomment-2780681151
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and additionally I fixed another issue with `libpq` in `pkgsStatic`, which I observed on the `haskell-updates` branch first:

https://github.com/NixOS/nixpkgs/blob/646c26ebd028cf8a50d25d7c54f3f548708d4de2/pkgs/development/haskell-modules/configuration-nix.nix#L1486-L1494

Added another commit for that, the above can be switched back to `libpq` after this fix.
