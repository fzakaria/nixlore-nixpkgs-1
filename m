From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 24 Apr 2025 21:03:31 +0000
Message-ID: <361571.rc2059228955@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2057528780@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2057528780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2059228955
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

Alas, there's no documentation other than in the template `pihole.toml` I've included and mentioned in the manual. I summarised it in the option description, do you think that's sufficient?
