From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: fix wrong attribute name in error message
Date: Thu, 12 Dec 2024 05:19:45 +0000
Message-ID: <364463.rc1881395906@nixpkgs.nixlore.dev>
In-Reply-To: <364463.patch.19d211f0c3ad@nixpkgs.nixlore.dev>
References: <364463@nixpkgs.nixlore.dev> <364463.patch.19d211f0c3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364463#discussion_r1881395906
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -874,7 +874,7 @@ mapAliases {
>        fonts.packages = [
>          ...
>          pkgs.nerd-fonts._0xproto
> -        pkgs.nerd-fonts.droid_sans_mono
> +        pkgs.nerd-fonts.droid-sans-mono
>        ]
>      or for all fonts
>        font.packages = [ ... ] ++ builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts)

:shame: should fix this too to be `fonts.package`
