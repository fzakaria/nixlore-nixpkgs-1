From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libFreeImage: init at 0-unstable-2024-11-28
Date: Mon, 19 May 2025 11:43:29 +0000
Message-ID: <408683.rc2095521243@nixpkgs.nixlore.dev>
In-Reply-To: <408683.patch.d7ef20ce9940@nixpkgs.nixlore.dev>
References: <408683@nixpkgs.nixlore.dev> <408683.patch.d7ef20ce9940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408683#discussion_r2095521243
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libFreeImage/package.nix b/pkgs/by-name/li/libFreeImage/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  libraw,
> +  openjpeg,
> +  jxrlib,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libfreeimage";
> +  version = "master";

Should be `0-unstable-YYYY-MM-DD`, with the date being the one from the latest commit (for `2666dee8132384885dd501a6a6db1bd86016ce0e`, that would be `0-unstable-2024-11-28`).
