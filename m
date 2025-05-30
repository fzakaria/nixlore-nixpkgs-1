From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloudflare-ddns: init at 1.15.1
Date: Fri, 30 May 2025 06:02:59 +0000
Message-ID: <394668.rc2115199749@nixpkgs.nixlore.dev>
In-Reply-To: <394668.patch.9007662fd02c@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev> <394668.patch.9007662fd02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668#discussion_r2115199749
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
> @@ -0,0 +1,332 @@
> [...]
> +    enable = mkEnableOption (mdDoc "Cloudflare Dynamic DNS service");
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.cloudflare-ddns;
> +      defaultText = literalExpression "pkgs.cloudflare-ddns";
> +      description = mdDoc "The cloudflare-ddns package to use.";
> +    };

use mkPackageOption
