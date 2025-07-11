From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: 0.18.5-Beta -> 0.19.0-Beta
Date: Fri, 11 Jul 2025 06:07:38 +0000
Message-ID: <424214.rc2199708544@nixpkgs.nixlore.dev>
In-Reply-To: <424214.patch.3ec61bf6d812@nixpkgs.nixlore.dev>
References: <424214@nixpkgs.nixlore.dev> <424214.patch.3ec61bf6d812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424214#discussion_r2199708544
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
> @@ -55,7 +55,7 @@ stdenv.mkDerivation {
>      homepage = "https://github.com/nikitabobko/AeroSpace";
>      description = "i3-like tiling window manager for macOS";
>      platforms = lib.platforms.darwin;
> -    maintainers = with lib.maintainers; [ alexandru0-dev ];
> +    maintainers = with lib.maintainers; [ alexandru0-dev ok-nick ];

you should run `nixfmt` from `nixfmt-rfc-style` package on the patch
```suggestion
    maintainers = with lib.maintainers; [
      alexandru0-dev
      ok-nick
    ];
```
I have no issue for you to be added as a maintainer (idk how useful that would be for this package as it's minimal tbh, maybe a from src package?)
I also enabled the releases notification on aerospace a couple of months ago so i don't miss anything, but I was asleep when I received it
I would have hoped that r-ryantm would help more so I can also merge them myself but it's finding updates with some delays (you can visit https://r.ryantm.com/log/aerospace/)
