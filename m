From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amiberry: init at 5.7.4
Date: Thu, 26 Sep 2024 15:22:06 +0000
Message-ID: <344667.rc1777308805@nixpkgs.nixlore.dev>
In-Reply-To: <344667.rc1777192041@nixpkgs.nixlore.dev>
References: <344667@nixpkgs.nixlore.dev> <344667.rc1777192041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344667#discussion_r1777308805
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  libserialport,
> +  portmidi,
> +  SDL2,
> +  SDL2_image,
> +  SDL2_ttf,
> +}:
> +
> +stdenv.mkDerivation rec {

@drupol I've implemented the `finalAttrs` pattern and removed the `rec`. Let me know what else needs fixing. Cheers!
