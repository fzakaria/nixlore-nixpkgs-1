From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarr: 2.4 -> 2.5, nixos/yarr: init
Date: Tue, 22 Apr 2025 16:46:22 +0000
Message-ID: <393922.rc2054484527@nixpkgs.nixlore.dev>
In-Reply-To: <393922.rc2054382232@nixpkgs.nixlore.dev>
References: <393922@nixpkgs.nixlore.dev> <393922.rc2054382232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393922#discussion_r2054484527
X-GitHub-Login: christoph-heiss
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

Good catch, I expanded the option documentation a bit.
