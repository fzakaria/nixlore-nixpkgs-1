From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 17:02:09 +0000
Message-ID: <286522.rc1478586773@nixpkgs.nixlore.dev>
In-Reply-To: <286522.patch.ff303455f342@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.patch.ff303455f342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478586773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libappimage/package.nix b/pkgs/by-name/li/libappimage/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  fuse,
> +  glib,
> +  libarchive,
> +  librsvg,
> +  squashfuse,
> +  zlib,
> +}: let
> +  xdg-utils-cxx = callPackage ./xdg-utils-cxx.nix {};

Regardless if this is useful or not, it should be in all-packages otherwise it cannot be overwritten without workarounds.
