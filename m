From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 18:34:31 +0000
Message-ID: <286522.rc1478717586@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478586773@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478586773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478717586
X-GitHub-Login: K900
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

Moved.
