From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 02 Feb 2024 13:13:07 +0000
Message-ID: <278454.rc1476044786@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1476032376@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1476032376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1476044786
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,89 @@
> [...]
> +      default = 9000;
> +      description = "Port on which to serve the Mealie service.";
> +    };
> +
> +    settings = lib.mkOption {
> +      type = lib.types.submodule {
> +        freeformType = with lib.types; attrsOf str;
> +      };

I tried to apply what was requested here https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1473151732
Isn't it part of the RFC to do so ?
