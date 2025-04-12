From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: add configureNginx option
Date: Sat, 12 Apr 2025 17:16:16 +0000
Message-ID: <385637.rc2040701665@nixpkgs.nixlore.dev>
In-Reply-To: <385637.rc2040680613@nixpkgs.nixlore.dev>
References: <385637@nixpkgs.nixlore.dev> <385637.rc2040680613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385637#discussion_r2040701665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -325,6 +325,19 @@ in
> [...]
> +    };
> +
> +    domain = lib.mkOption {
> +      type = lib.types.str;
> +      example = "paperless.example.com";
> +      description = "Domain under which paperless will be available.";
> +    };
> +

It sets already PAPERLESS_URL and I now made it unconditional from nginx.
