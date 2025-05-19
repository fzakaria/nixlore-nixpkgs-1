From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libFreeImage: init at 0-unstable-2024-11-28
Date: Mon, 19 May 2025 11:46:39 +0000
Message-ID: <408683.rc2095527141@nixpkgs.nixlore.dev>
In-Reply-To: <408683.patch.d7ef20ce9940@nixpkgs.nixlore.dev>
References: <408683@nixpkgs.nixlore.dev> <408683.patch.d7ef20ce9940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408683#discussion_r2095527141
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libFreeImage/package.nix b/pkgs/by-name/li/libFreeImage/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  openexr,
> +  zlib,
> +  libraw,
> +  openjpeg,
> +  jxrlib,
> +}:
> +
> +stdenv.mkDerivation rec {

Use `finalAttrs`, remove `rec`.

https://nixos.org/manual/nixpkgs/unstable/#sec-using-stdenv
