From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mealie: add extraOptions to allow setting trusted proxies
Date: Wed, 28 May 2025 07:36:56 +0000
Message-ID: <408843.rc2111160083@nixpkgs.nixlore.dev>
In-Reply-To: <408843.rc2108317912@nixpkgs.nixlore.dev>
References: <408843@nixpkgs.nixlore.dev> <408843.rc2108317912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408843#discussion_r2111160083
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

If that would require multiple configs to be set on the NixOS config (like some nginx config as well), that would have been worth it, now it's just sugar around the specific command line argument of gunicorn

So I'm in favor of dropping it for now, and I'll try to write down a mealie wiki page soon !
