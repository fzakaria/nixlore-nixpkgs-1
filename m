From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix`: check fallback paths
Date: Sat, 11 Nov 2023 13:12:17 +0000
Message-ID: <266347.rc1390225167@nixpkgs.nixlore.dev>
In-Reply-To: <266347.patch.4105d387f4ea@nixpkgs.nixlore.dev>
References: <266347@nixpkgs.nixlore.dev> <266347.patch.4105d387f4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266347#discussion_r1390225167
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -112,6 +113,37 @@ let
> [...]
> +            exit 1
> +          else
> +            echo "nix-fallback-paths versions up to date"
> +            touch $out
> +          fi
> +        '';
> +    }
> +    pkg;

This is nixos-specific; it belongs in `nixos/` not in `nixpkgs/pkgs/`.
