From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 24 Apr 2025 19:23:20 +0000
Message-ID: <361571.rc2059090489@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2057528780@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2057528780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2059090489
X-GitHub-Login: averyvigolo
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

The whole option submodule stuff? I thought providing a structured value was an improvement over the obscure suffix system they use, but I don't feel too strongly about it
