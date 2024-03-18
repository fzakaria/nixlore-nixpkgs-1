From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] engelsystem: cleanup
Date: Mon, 18 Mar 2024 15:58:42 +0000
Message-ID: <296921.rc1528836931@nixpkgs.nixlore.dev>
In-Reply-To: <296921.patch.93aba53a0841@nixpkgs.nixlore.dev>
References: <296921@nixpkgs.nixlore.dev> <296921.patch.93aba53a0841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296921#discussion_r1528836931
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
> @@ -101,7 +99,7 @@ in {
>        '';
>  
>      services.phpfpm.pools.engelsystem = {
> -      phpPackage = phpExt;
> +      phpPackage = pkgs.php;

Isn't this definition redundant in that case?
