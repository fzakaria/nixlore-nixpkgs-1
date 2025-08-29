From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Fri, 29 Aug 2025 18:42:12 +0000
Message-ID: <422562.rc2310856433@nixpkgs.nixlore.dev>
In-Reply-To: <422562.patch.261fc46846ec@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev> <422562.patch.261fc46846ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#discussion_r2310856433
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collada-dom/package.nix b/pkgs/by-name/co/collada-dom/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  readline,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "collada-dom";
> +  version = "2.5.1";
> +
> +  __structuredAttrs = true;

Why is `__structuredAttrs` needed? It seems to build fine without it.
