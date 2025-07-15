From: "shokerplz" <shokerplz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloudflare-ddns: init at 1.15.1
Date: Tue, 15 Jul 2025 22:57:34 +0000
Message-ID: <394668.rc2208861188@nixpkgs.nixlore.dev>
In-Reply-To: <394668.rc2115199749@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev> <394668.rc2115199749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668#discussion_r2208861188
X-GitHub-Login: shokerplz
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

done
