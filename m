From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: add meta for internal package
Date: Mon, 09 Sep 2024 14:44:44 +0000
Message-ID: <340771.rc1750405931@nixpkgs.nixlore.dev>
In-Reply-To: <340771.patch.d7423b75c9bc@nixpkgs.nixlore.dev>
References: <340771@nixpkgs.nixlore.dev> <340771.patch.d7423b75c9bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340771#discussion_r1750405931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -68,10 +82,7 @@ let
>        Guanran928
>        bot-wxt1221
>      ];
> -    platforms = [
> -      "x86_64-linux"
> -      "aarch64-linux"
> -    ];
> +    platforms = lib.platforms.linux;

We probably want to keep the old explicit platforms as linux contains also i686 and things like powerpc and whatnot.
