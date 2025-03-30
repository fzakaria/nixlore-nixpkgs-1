From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis_5-bin: rename from ocis-bin
Date: Sun, 30 Mar 2025 13:15:36 +0000
Message-ID: <394598.rc2020154891@nixpkgs.nixlore.dev>
In-Reply-To: <394598.rc2020153603@nixpkgs.nixlore.dev>
References: <394598@nixpkgs.nixlore.dev> <394598.rc2020153603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394598#discussion_r2020154891
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -16,7 +17,13 @@ in
>      services.ocis = {
>        enable = lib.mkEnableOption "ownCloud Infinite Scale";
>  
> -      package = lib.mkPackageOption pkgs "ocis-bin" { };
> +      package = lib.mkPackageOption pkgs "ocis-bin5" { };
> +
> +      package = lib.mkOption {

Ugh, without committing that fix. thanks.
