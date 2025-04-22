From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarr: 2.4 -> 2.5, nixos/yarr: init
Date: Tue, 22 Apr 2025 15:40:17 +0000
Message-ID: <393922.rc2054382232@nixpkgs.nixlore.dev>
In-Reply-To: <393922.patch.ba3fecf0ef5f@nixpkgs.nixlore.dev>
References: <393922@nixpkgs.nixlore.dev> <393922.patch.ba3fecf0ef5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393922#discussion_r2054382232
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/yarr.nix b/nixos/modules/services/misc/yarr.nix
> @@ -0,0 +1,120 @@
> [...]
> +    enable = mkEnableOption "Yet another rss reader";
> +
> +    package = mkPackageOption pkgs "yarr" { };
> +
> +    environmentFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = "Environment file for specifying secrets.";

It's not clear where to get the available options
