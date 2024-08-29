From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.znapzend: remove `with lib;`
Date: Thu, 29 Aug 2024 22:19:32 +0000
Message-ID: <338045.rc1737282331@nixpkgs.nixlore.dev>
In-Reply-To: <338045.rc1735391099@nixpkgs.nixlore.dev>
References: <338045@nixpkgs.nixlore.dev> <338045.rc1735391099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338045#discussion_r1737282331
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
> @@ -1,7 +1,5 @@
>  { config, lib, pkgs, ... }:
> -
> -with lib;
> -with types;
> +with lib.types;

done
