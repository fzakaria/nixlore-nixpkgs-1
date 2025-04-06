From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 06 Apr 2025 20:49:50 +0000
Message-ID: <361571.rc2030267403@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.727fe21d5dce@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.727fe21d5dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2030267403
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pihole-web.nix b/nixos/modules/services/web-apps/pihole-web.nix
> @@ -0,0 +1,144 @@
> [...]
> +      type = types.enum [
> +        "C"
> +        "F"
> +      ];
> +      description = "Temperature display unit";
> +      default = "C";
> +      example = "F";
> +    };

Is this necessary to have as an option? Not against it, it feels quite minor as an option
