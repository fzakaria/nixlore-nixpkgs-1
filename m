From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dosbox-staging: 0.80.1 -> 0.81.1
Date: Sat, 11 May 2024 11:46:14 +0000
Message-ID: <310664.rc1597434849@nixpkgs.nixlore.dev>
In-Reply-To: <310664.patch.1a0c12d45e43@nixpkgs.nixlore.dev>
References: <310664@nixpkgs.nixlore.dev> <310664.patch.1a0c12d45e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310664#discussion_r1597434849
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -136,7 +88,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        genericName = "DOS emulator";
> -      categories = [ "Emulator" "Game" ];
> +      categories = [
> +        "Emulator"
> +        "Game"
> +      ];
>      })
>    ];

Can we replace this with the [upstream desktop file](https://github.com/dosbox-staging/dosbox-staging/blob/main/contrib/linux/dosbox-staging.desktop)? Or at least bring this more in line with it? Comment & name should be changed, I think.
