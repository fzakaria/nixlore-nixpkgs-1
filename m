From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc13: 13.2.0 -> 13.3.0
Date: Thu, 30 May 2024 08:53:27 +0000
Message-ID: <313489.c2139076655@nixpkgs.nixlore.dev>
In-Reply-To: <313489@nixpkgs.nixlore.dev>
References: <313489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313489#issuecomment-2139076655
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/m094ajwgzkikf2w82smda5fg0cbfsb2n-gcc-13-darwin-aarch64-support.patch.drv':
>          specified: sha256-xekjZDDvbtvdp96axwv3niFigHekgyLOx/PwZMz8JD0=
>             got:    sha256-RBTCBXIveGwuQGJLzMW/UexpUZdDgdXprp/G2NHkmQo=
> ```

Ah, I completely missed that it's `fetchpatch` and not `fetchurl` and used `nix-prefetch-url` to get the initial hash. Updated. Thank you!
