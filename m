From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mealie: add extraOptions to allow setting trusted proxies
Date: Tue, 27 May 2025 06:43:33 +0000
Message-ID: <408843.rc2108317912@nixpkgs.nixlore.dev>
In-Reply-To: <408843.patch.a7f40a2648fe@nixpkgs.nixlore.dev>
References: <408843@nixpkgs.nixlore.dev> <408843.patch.a7f40a2648fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408843#discussion_r2108317912
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -60,6 +69,12 @@ in
>          '';
>        };
>      };
> +
> +    trustedProxies = lib.mkOption {

This option seams quite too specific, and can be spared if we simply add in the documentation "if you use proxy, ...blablabla... use the option `--forwarded-allow-ips` ...blablabla..."

I'd be in favor of creating a NixOS Wiki page for Mealie, and adding this specific case to it.
