From: "peromage" <peromage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rime-wanxiang: add data updater
Date: Wed, 09 Jul 2025 16:02:35 +0000
Message-ID: <418310.rc2195401620@nixpkgs.nixlore.dev>
In-Reply-To: <418310.patch.1e8f0fd84eef@nixpkgs.nixlore.dev>
References: <418310@nixpkgs.nixlore.dev> <418310.patch.1e8f0fd84eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418310#discussion_r2195401620
X-GitHub-Login: peromage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
> @@ -5,29 +5,38 @@
> [...]
> +let
> +  dataUpdater = callPackage ./data-updater.nix { };
> +
> +in
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "rime-wanxiang";
> -  version = "7.1.1";
> +  version = "8.1.4";

This is the version at the time when I was editing this file. Not the latest, but I'd rather leave it to the bot for version update.
