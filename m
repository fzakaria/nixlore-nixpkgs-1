From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servo: 0-unstable-2024-09-09 -> 0-unstable-2025-01-14
Date: Wed, 15 Jan 2025 10:26:39 +0000
Message-ID: <373903.rc1916311183@nixpkgs.nixlore.dev>
In-Reply-To: <373903.patch.57e6060a4467@nixpkgs.nixlore.dev>
References: <373903@nixpkgs.nixlore.dev> <373903.patch.57e6060a4467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373903#discussion_r1916311183
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -20,69 +18,72 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "servo";
>      repo = "servo";
> -    rev = "938fd8c12fc2489303e12538d3e3585bd771141f";
> -    hash = "sha256-CrpEBFYd8Qd0rxSnT81IvtxxEuYG0jWGJeHISvxalyY=";
> +    rev = "f5ef8aaed32e6a6da3faca3a710e73cd35c31059";
> +    hash = "sha256-SX1OdMAQ42YE0n5LSiLsM1C1Jmr/TwgGMlui+Qhi3W4=";

I get hash mismatch

```
error: hash mismatch in fixed-output derivation '/nix/store/8x5jakwmhdansgyby32s5dmmacdd0k9x-source.drv':
        likely URL: https://github.com/servo/servo/archive/f5ef8aaed32e6a6da3faca3a710e73cd35c31059.tar.gz
         specified: sha256-SX1OdMAQ42YE0n5LSiLsM1C1Jmr/TwgGMlui+Qhi3W4=
            got:    sha256-LaAg07Lp/oWNsrtqM6UrqmPAm/ajmPJPZb5O7q9eLO8=
```
