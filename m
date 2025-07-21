From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbutler: 0.14.19 -> 0.15.2
Date: Mon, 21 Jul 2025 16:13:27 +0000
Message-ID: <424156.c3097389595@nixpkgs.nixlore.dev>
In-Reply-To: <424156@nixpkgs.nixlore.dev>
References: <424156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424156#issuecomment-3097389595
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the following on `aarch64-darwin`:
```
error: hash mismatch in fixed-output derivation '/nix/store/3wgw3ll002rpk3nv3f22zl6815d64vds-gitbutler-pnpm-deps.drv':
         specified: sha256-XdAC+t1Aax6nSo2tbRSxA8aUR3QbHO09DuNZ5TMriHA=
            got:    sha256-ieCejiVwqtQLDLfjJumj6OF9I+Y6chQE8ATU1PLTzeo=
```
