From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: Update darwin sdk version
Date: Tue, 03 Dec 2024 18:45:12 +0000
Message-ID: <361319.rc1868230601@nixpkgs.nixlore.dev>
In-Reply-To: <361319.patch.9dfb922a3577@nixpkgs.nixlore.dev>
References: <361319@nixpkgs.nixlore.dev> <361319.patch.9dfb922a3577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361319#discussion_r1868230601
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -107,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = with qt6Packages; [
>      curl
>      ffmpeg
> +    fontconfig

Will this make the `programs.ladybird.enable` option obsolete?
