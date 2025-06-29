From: "zvictor" <zvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2025.06.18.08.11.stable_03 -> 0.2025.06.20.22.47.stable_05
Date: Sun, 29 Jun 2025 12:44:20 +0000
Message-ID: <419615.c3016665007@nixpkgs.nixlore.dev>
In-Reply-To: <419615@nixpkgs.nixlore.dev>
References: <419615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419615#issuecomment-3016665007
X-GitHub-Login: zvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't update NixOS since this PR got merged.

```haskell
error: hash mismatch in fixed-output derivation '/nix/store/dw4pnv5qz5wvvmpkffqhzb30znyz3kyk-warp-terminal-v0.2025.06.20.22.47.stable_05-1-x86_64.pkg.tar.zst.drv':
         specified: sha256-h0ODaO3SJcZAxFRFBYYjWXQYsRAemGizn/YA7AF36pw=
            got:    sha256-yrwS6rqSGkiWNjr17MVyH+ZQL2CTUqt6coi8qWfq0Gg=
error: 1 dependencies of derivation '/nix/store/3r6s5gvgmnvzlz6jdd3kkdv6mx568ss7-warp-terminal-0.2025.06.20.22.47.stable_05.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i3ppszvizwg1m0dp54l4y1dkp0xvn5vh-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vs7ls5490vqpm7bwq47cqz59hz30rdq6-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jss2xr8ri1m2xzx57hk8brw3g31c9yk2-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gn9h9nz5j1y32lipb3ha5cl7aa7kh0zy-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9bjgcwhgab9g1zwrly0hnixajrv72ksg-nixos-system-zvictor-i7-25.05.20250626.a676066.drv' failed to build
```
