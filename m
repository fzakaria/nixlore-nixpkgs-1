From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 20:17:18 +0000
Message-ID: <399627.rc2051076140@nixpkgs.nixlore.dev>
In-Reply-To: <399627.rc2050959006@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.rc2050959006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2051076140
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/livekit.nix b/nixos/modules/services/networking/livekit.nix
> @@ -0,0 +1,130 @@
> [...]
> +        The key and secret are used by other clients or services to connect to your Livekit instance.
> +      '';
> +    };
> +
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Opens ports 50000 to 51000 on the firewall.";

Fixed.
