From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove periods from lib.mkEnableOption
Date: Fri, 02 Aug 2024 15:42:52 +0000
Message-ID: <331800.rc1702025300@nixpkgs.nixlore.dev>
In-Reply-To: <331800.rc1702023603@nixpkgs.nixlore.dev>
References: <331800@nixpkgs.nixlore.dev> <331800.rc1702023603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331800#discussion_r1702025300
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/blenderfarm.nix b/nixos/modules/services/misc/blenderfarm.nix
> @@ -18,9 +18,9 @@ in
>    meta.maintainers = with lib.maintainers; [ gador ];
>  
>    options.services.blendfarm = with lib.types; {
> -    enable = lib.mkEnableOption "Blendfarm, a render farm management software for Blender.";
> +    enable = lib.mkEnableOption "Blendfarm, a render farm management software for Blender";
>      package = lib.mkPackageOption pkgs "blendfarm" { };
> -    openFirewall = lib.mkEnableOption "Allow blendfarm network access through the firewall.";
> +    openFirewall = lib.mkEnableOption "Allow blendfarm network access through the firewall";

although "enable allowing" doesn't read that well either, lol
