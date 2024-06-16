From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/lprint: Initial lprint service
Date: Sun, 16 Jun 2024 02:35:58 +0000
Message-ID: <317475.rc1641597477@nixpkgs.nixlore.dev>
In-Reply-To: <317475.rc1641594463@nixpkgs.nixlore.dev>
References: <317475@nixpkgs.nixlore.dev> <317475.rc1641594463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317475#discussion_r1641597477
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/lprint.nix b/nixos/modules/services/printing/lprint.nix
> @@ -0,0 +1,520 @@
> [...]
> +        };
> +        doubleSided = lib.mkOption {
> +          type = types.bool;
> +          default = false;
> +          description = ''
> +            Whether the printer supports double-sided printing.
> +          '';
> +        };

Is there a reason why? This isn't enabling a feature, so the description and merge logic will be incorrect.
