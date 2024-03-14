From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: add wayland and package option
Date: Thu, 14 Mar 2024 19:10:50 +0000
Message-ID: <285138.rc1525373387@nixpkgs.nixlore.dev>
In-Reply-To: <285138.rc1478367044@nixpkgs.nixlore.dev>
References: <285138@nixpkgs.nixlore.dev> <285138.rc1478367044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285138#discussion_r1525373387
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -6,19 +6,28 @@ in {
> [...]
> +    services.espanso = {
> +      enable = mkEnableOption (lib.mdDoc "Espanso");
> +      package = mkPackageOption pkgs "espanso" { };
> +      wayland = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc "Use the Wayland build of Espanso.";
> +      };

> It would probably cleaner to add the wayland variant to the related options of the package option

@SuperSandro2000 could you explain exactly what you meant here?
