From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Mon, 03 Mar 2025 23:02:11 +0000
Message-ID: <386013.rc1978361510@nixpkgs.nixlore.dev>
In-Reply-To: <386013.patch.dd87a30c58b9@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.patch.dd87a30c58b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1978361510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +      django-extensions
> +      django-import-export
> +      django-ipware
> +      django-ninja
> +      django-organizations
> +      django-prometheus
> +      django-redis
> +      django-rest-mfa

Can we fetch https://gitlab.com/glitchtip/glitchtip-backend/-/commit/a34cbea6e6b7f283e74af008e88be8b014b38020 to avoid adding that deprecated and archived dependency?
