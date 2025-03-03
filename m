From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroic-unwrapped: 2.15.2 -> 2.16.0
Date: Mon, 03 Mar 2025 01:28:20 +0000
Message-ID: <386424.rc1976778926@nixpkgs.nixlore.dev>
In-Reply-To: <386424.rc1976777255@nixpkgs.nixlore.dev>
References: <386424@nixpkgs.nixlore.dev> <386424.rc1976777255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386424#discussion_r1976778926
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
> @@ -40,6 +41,7 @@ buildFHSEnv {
>        xorg.xrandr
>        zstd
>      ]
> +    ++ lib.optional useNixpkgsUmu pkgs.umu-launcher

Understood! Thanks.
