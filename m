From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: add meta for internal package
Date: Tue, 10 Sep 2024 04:42:04 +0000
Message-ID: <340771.rc1751242476@nixpkgs.nixlore.dev>
In-Reply-To: <340771.rc1750405931@nixpkgs.nixlore.dev>
References: <340771@nixpkgs.nixlore.dev> <340771.rc1750405931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340771#discussion_r1751242476
X-GitHub-Login: Bot-wxt1221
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

Done.
