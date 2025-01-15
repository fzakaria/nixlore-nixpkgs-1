From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumeric: fix cross build
Date: Wed, 15 Jan 2025 18:57:05 +0000
Message-ID: <374007.rc1917194615@nixpkgs.nixlore.dev>
In-Reply-To: <374007.patch.a858b339e202@nixpkgs.nixlore.dev>
References: <374007@nixpkgs.nixlore.dev> <374007.patch.a858b339e202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374007#discussion_r1917194615
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnumeric/package.nix b/pkgs/by-name/gn/gnumeric/package.nix
> @@ -27,17 +31,28 @@ stdenv.mkDerivation rec {
>      sha256 = "r/ULG2I0DCT8z0U9X60+f7c/S8SzT340tsPS2a9qHk8=";
>    };
>  
> +  postPatch = ''

For GNOME packages, we prefer having all the phases in the bottom, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
