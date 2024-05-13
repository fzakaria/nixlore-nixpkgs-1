From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma6: mark dolphin + spectacle as optional packages & reorganize dependencies
Date: Mon, 13 May 2024 11:55:11 +0000
Message-ID: <309127.rc1598347270@nixpkgs.nixlore.dev>
In-Reply-To: <309127.patch.d9443cb26b58@nixpkgs.nixlore.dev>
References: <309127@nixpkgs.nixlore.dev> <309127.patch.d9443cb26b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309127#discussion_r1598347270
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -87,30 +88,27 @@ in {
> [...]
>          kwrited # wall message proxy, not to be confused with kwrite
> -
> -        milou
> -        polkit-kde-agent-1
> -
> +        baloo # system indexer
> +        milou # search engine atop baloo
> +        ffmpegthumbs # video thumbnailer

Really doesn't make much sense to have this non-optional and Dolphin optional
