From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 24 Apr 2025 19:48:44 +0000
Message-ID: <361571.rc2059123202@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2057528780@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2057528780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2059123202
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

Oh wait, I just didn't read it correctly. For some reason I though you were parsing the strings, but it's a pihole thing.
Maybe put a link to the documentation for the suffix system stuff.
