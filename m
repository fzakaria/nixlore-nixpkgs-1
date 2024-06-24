From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supermariowar: init at 2.0-unstable-2024-06-22
Date: Mon, 24 Jun 2024 19:46:09 +0000
Message-ID: <321668.rc1651536275@nixpkgs.nixlore.dev>
In-Reply-To: <321668.patch.15582e9b5ff1@nixpkgs.nixlore.dev>
References: <321668@nixpkgs.nixlore.dev> <321668.patch.15582e9b5ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321668#discussion_r1651536275
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supermariowar/package.nix b/pkgs/by-name/su/supermariowar/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +, yaml-cpp
> +, SDL2
> +, SDL2_image
> +, SDL2_mixer
> +, zlib
> +}:
> +
> +stdenv.mkDerivation rec {

It's recommended to use `finalAttrs` here instead of `rec`ursion.
