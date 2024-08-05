From: "randomnetcat" <randomnetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: Add phpPackage option
Date: Mon, 05 Aug 2024 01:36:03 +0000
Message-ID: <331887.rc1703450488@nixpkgs.nixlore.dev>
In-Reply-To: <331887.rc1702714391@nixpkgs.nixlore.dev>
References: <331887@nixpkgs.nixlore.dev> <331887.rc1702714391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331887#discussion_r1703450488
X-GitHub-Login: randomnetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -18,8 +18,7 @@ let
>    cacheDir = "/var/cache/mediawiki";
>    stateDir = "/var/lib/mediawiki";
>  
> -  # https://www.mediawiki.org/wiki/Compatibility
> -  php = pkgs.php81;
> +  php = cfg.phpPackage;

Sure.
