From: "j2ghz" <j2ghz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nzbget: add option to override package
Date: Sat, 09 Nov 2024 12:13:57 +0000
Message-ID: <302204.rc1835349848@nixpkgs.nixlore.dev>
In-Reply-To: <302204.rc1834299414@nixpkgs.nixlore.dev>
References: <302204@nixpkgs.nixlore.dev> <302204.rc1834299414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302204#discussion_r1835349848
X-GitHub-Login: j2ghz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -4,7 +4,7 @@ with lib;
>  
>  let
>    cfg = config.services.nzbget;
> -  pkg = pkgs.nzbget;
> +  pkg = cfg.package;

Done
