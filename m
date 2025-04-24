From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 24 Apr 2025 19:18:09 +0000
Message-ID: <361571.rc2059084195@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2057513922@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2057513922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2059084195
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,433 @@
> [...]
> +    logDirectory = mkOption {
> +      type = types.path;
> +      default = "/var/log/pihole";
> +      description = ''
> +        Path for pihole log files.
> +        pihole does not support any path other than /var/log/pihole.
> +      '';
> +    };

This path is now properly configurable in v6, so it can be set by users
