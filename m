From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vintagestory: init at 1.20.11
Date: Sun, 08 Jun 2025 17:12:28 +0000
Message-ID: <414845.rc2134774609@nixpkgs.nixlore.dev>
In-Reply-To: <414845.patch.e29d673ab226@nixpkgs.nixlore.dev>
References: <414845@nixpkgs.nixlore.dev> <414845.patch.e29d673ab226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414845#discussion_r2134774609
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/vintagestory.nix b/nixos/modules/services/games/vintagestory.nix
> @@ -0,0 +1,118 @@
> [...]
> +  cfg = config.services.vintagestory;
> +in
> +{
> +  options.services.vintagestory = {
> +    enable = lib.mkEnableOption "Vintagestory server";
> +    package = lib.mkPackageOption pkgs "vintagestory" { };
> +
> +    openFirewall = lib.mkEnableOption "open the firewall on the specified port";

This will read as "Whether to enable open..." which doesn't really make sense
