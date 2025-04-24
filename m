From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 24 Apr 2025 04:29:54 +0000
Message-ID: <361571.rc2057511025@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.8f5d24c1b2a4@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.8f5d24c1b2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2057511025
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,433 @@
> [...]
> +        Also see services.dnsmasq.settings.log-queries to completely disable
> +        query logging.
> +      '';
> +      default = 0;
> +      example = "3";
> +    };
> +
> +    openFirewall = mkOption {

Perhaps `openFirewallDHCP` is a bit better here since there's another firewall configuration option.
