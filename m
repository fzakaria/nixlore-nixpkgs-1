From: "ok-nick" <ok-nick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: 0.18.5-Beta -> 0.19.0-Beta
Date: Sat, 12 Jul 2025 03:26:59 +0000
Message-ID: <424214.rc2202280062@nixpkgs.nixlore.dev>
In-Reply-To: <424214.rc2199708544@nixpkgs.nixlore.dev>
References: <424214@nixpkgs.nixlore.dev> <424214.rc2199708544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424214#discussion_r2202280062
X-GitHub-Login: ok-nick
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

I like the notifications when this package is updated in nixpkgs.
