From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kimai: init at 2.10.0
Date: Sun, 17 Mar 2024 22:44:17 +0000
Message-ID: <296049.rc1527631702@nixpkgs.nixlore.dev>
In-Reply-To: <296049.patch.63e1939ae629@nixpkgs.nixlore.dev>
References: <296049@nixpkgs.nixlore.dev> <296049.patch.63e1939ae629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296049#discussion_r1527631702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kimai.nix b/nixos/modules/services/web-apps/kimai.nix
> @@ -0,0 +1,218 @@
> [...]
> +      description = lib.mdDoc ''
> +        The MAILER_URL env var from KIMAI:
> +        https://github.com/kimai/kimai/blob/main/.env.dist#L30
> +      '';
> +    };
> +    appSecret = mkOption {
> +      type = types.str;
> +      default = "change_this_to_something_unique";

This should be read from a file to be secure
