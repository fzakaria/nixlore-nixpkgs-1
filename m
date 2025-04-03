From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monica: add phpPackage option and pass it to phpfpm pool
Date: Thu, 03 Apr 2025 13:53:14 +0000
Message-ID: <395761.rc2027052261@nixpkgs.nixlore.dev>
In-Reply-To: <395761.rc2027034620@nixpkgs.nixlore.dev>
References: <395761@nixpkgs.nixlore.dev> <395761.rc2027034620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395761#discussion_r2027052261
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
> @@ -16,7 +16,8 @@ let
>    user = cfg.user;
>    group = cfg.group;
>  
> -  php = lib.getExe pkgs.php83;
> +  phpPackage = cfg.phpPackage;

done
