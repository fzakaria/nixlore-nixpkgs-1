From: "vntsuyo" <vntsuyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crengine-ng: init at 0.9.12
Date: Sun, 04 May 2025 03:57:02 +0000
Message-ID: <401941.rc2072513909@nixpkgs.nixlore.dev>
In-Reply-To: <401941.rc2063064801@nixpkgs.nixlore.dev>
References: <401941@nixpkgs.nixlore.dev> <401941.rc2063064801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401941#discussion_r2072513909
X-GitHub-Login: vntsuyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crengine-ng/package.nix b/pkgs/by-name/cr/crengine-ng/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  harfbuzz,
> +  zlib,
> +  zstd,
> +  libpng,
> +  libjpeg,
> +  utf8proc,
> +}:
> +stdenv.mkDerivation rec {

Done!
