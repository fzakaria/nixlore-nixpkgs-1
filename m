From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] engelsystem: 3.4.1 -> 3.5.0
Date: Sun, 17 Mar 2024 14:34:44 +0000
Message-ID: <296617.rc1527525873@nixpkgs.nixlore.dev>
In-Reply-To: <296617.rc1527509116@nixpkgs.nixlore.dev>
References: <296617@nixpkgs.nixlore.dev> <296617.rc1527509116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296617#discussion_r1527525873
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
> @@ -99,7 +101,7 @@ in {
>        '';
>  
>      services.phpfpm.pools.engelsystem = {
> -      phpPackage = pkgs.php81;
> +      phpPackage = phpExt;

I will go for the pkgs.php option as I prefer to just use the default over hardcoding it. Becauae if that was done already we wouldn't have had a problem in the first place. (Only outdated php version, but not missing extension)

Added to my todo list and I'll create a new PR tomorrow.
