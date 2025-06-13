From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.9.0 -> 2.9.1
Date: Fri, 13 Jun 2025 08:51:09 +0000
Message-ID: <390476.rc2144525827@nixpkgs.nixlore.dev>
In-Reply-To: <390476.rc1997698011@nixpkgs.nixlore.dev>
References: <390476@nixpkgs.nixlore.dev> <390476.rc1997698011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390476#discussion_r2144525827
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z3/z3-cmake/package.nix b/pkgs/by-name/z3/z3-cmake/package.nix
> @@ -0,0 +1,18 @@
> +{stdenv, z3, cmake, python3}:
> +
> +stdenv.mkDerivation {
> +  inherit (z3) pname version src;

z3 built against cmake in https://github.com/NixOS/nixpkgs/pull/415966
