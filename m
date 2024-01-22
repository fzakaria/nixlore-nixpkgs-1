From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfio: init at 20221025
Date: Mon, 22 Jan 2024 01:14:20 +0000
Message-ID: <278343.rc1461251892@nixpkgs.nixlore.dev>
In-Reply-To: <278343.rc1461244785@nixpkgs.nixlore.dev>
References: <278343@nixpkgs.nixlore.dev> <278343.rc1461244785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278343#discussion_r1461251892
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbfio/default.nix b/pkgs/development/libraries/libbfio/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "20221025";
> +  pname = "libbfio";
> +
> +  src = fetchurl {
> +    url = "https://github.com/libyal/libbfio/releases/download/${version}/libbfio-alpha-${version}.tar.gz";
> +    hash = "sha256-GBS9oVZxdvo4Sv8DaZU0t97aN1oHktkvAsPpemLlOyc=";
> +  };

@h7x4 fixed and changed hash correctly.
