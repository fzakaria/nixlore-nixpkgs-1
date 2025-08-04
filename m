From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Mon, 04 Aug 2025 07:35:59 +0000
Message-ID: <422562.rc2250656870@nixpkgs.nixlore.dev>
In-Reply-To: <422562.patch.261fc46846ec@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev> <422562.patch.261fc46846ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#discussion_r2250656870
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collada-dom/package.nix b/pkgs/by-name/co/collada-dom/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "collada-dom";
> +  version = "2.5.0-unstable-2020-01-03";
> +
> +  src = fetchFromGitHub {
> +    owner = "rdiankov";
> +    repo = "collada-dom";
> +    rev = "c1e20b7d6ff806237030fe82f126cb86d661f063";
> +    sha256 = "sha256-A1ne/D6S0shwCzb9spd1MoSt/238HWA8dvgd+DC9cXc=";

sha256 -> hash
