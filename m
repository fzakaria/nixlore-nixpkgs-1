From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.intl: icu64 -> icu73
Date: Sat, 23 Dec 2023 19:11:46 +0000
Message-ID: <276054.rc1435682217@nixpkgs.nixlore.dev>
In-Reply-To: <276054.patch.33a1b6e587ff@nixpkgs.nixlore.dev>
References: <276054@nixpkgs.nixlore.dev> <276054.patch.33a1b6e587ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276054#discussion_r1435682217
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -420,7 +420,7 @@ lib.makeScope pkgs.newScope (self: with self; {
>          }
>          {
>            name = "intl";
> -          buildInputs = [ icu64 ];
> +          buildInputs = [ icu73 ];

What about switching to just `icu`. So it would be always up to date. wdym @drupol
