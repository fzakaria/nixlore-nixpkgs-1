From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: 0.18.5-Beta -> 0.19.0-Beta
Date: Sat, 12 Jul 2025 05:57:22 +0000
Message-ID: <424214.rc2202349161@nixpkgs.nixlore.dev>
In-Reply-To: <424214.rc2199708544@nixpkgs.nixlore.dev>
References: <424214@nixpkgs.nixlore.dev> <424214.rc2199708544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424214#discussion_r2202349161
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

Wait.. so you only want the notifications or do you want to maintain this package?
Because if it's the latter, it's ok

Otherwise I would like to request from you to actually remove yourself from the maintainers attribute
