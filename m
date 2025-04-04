From: "gshipunov" <gshipunov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kikit: 1.7.1 -> 1.7.2, python3.pkgs.pcbnewtransition: 0.5.0 -> 0.5.2: Fix kikit build
Date: Fri, 04 Apr 2025 12:04:41 +0000
Message-ID: <395213.c2778495605@nixpkgs.nixlore.dev>
In-Reply-To: <395213@nixpkgs.nixlore.dev>
References: <395213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395213#issuecomment-2778495605
X-GitHub-Login: gshipunov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've applied the changes on top of the current `nixos-unstable`, and got a hash mismatch
```
error: hash mismatch in fixed-output derivation '/nix/store/wbf14mbbl9c5l4wqsjn526jbwbm9iv7n-source.drv':
        likely URL: https://github.com/yaqwsx/KiKit/archive/refs/tags/v1.7.2.tar.gz
         specified: sha256-dM4koOoWuwo8vjq6AM+U3PpYFEcg9Xbk1xhAnTiKRpA=
            got:    sha256-mwe/CajmQD5nDNYtQXRQm4vIJJiY7P5uFrvn8Ngjqc4=
error: 1 dependencies of derivation '/nix/store/xxw0pc2a433kmxgmxlhsm1v1ac72nc95-kikit-1.7.2.drv' failed to build
```

After updating the hash it builds. Didn't get the opportunity to test it yet.
