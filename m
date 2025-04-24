From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 24 Apr 2025 04:50:08 +0000
Message-ID: <361571.rc2057528780@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.727fe21d5dce@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.727fe21d5dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2057528780
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pihole-web.nix b/nixos/modules/services/web-apps/pihole-web.nix
> @@ -0,0 +1,107 @@
> [...]
> +          };
> +        };
> +      in
> +      mkOption {
> +        type = types.listOf (
> +          types.oneOf [
> +            types.port
> +            types.str

Personally not a fan of the string parsing here. It seems overly complex for not that much gain.
