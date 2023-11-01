From: "schoettl" <schoettl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dolibarr: add package option
Date: Wed, 01 Nov 2023 07:59:11 +0000
Message-ID: <264661.rc1378493846@nixpkgs.nixlore.dev>
In-Reply-To: <264661.rc1378232979@nixpkgs.nixlore.dev>
References: <264661@nixpkgs.nixlore.dev> <264661.rc1378232979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264661#discussion_r1378493846
X-GitHub-Login: schoettl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
> @@ -50,6 +50,16 @@ in
> [...]
> +      default = pkgs.dolibarr;
> +      defaultText = literalExpression "pkgs.dolibarr";
> +      example = literalExpression "unstable.dolibarr";
> +      description = lib.mdDoc ''
> +        Dolibarr package to use.
> +      '';
> +    };
> +

Thanks, I switched to it. Much simpler now :) I remember having seen it in the manual but I wasn't sure if it's endorsed.
