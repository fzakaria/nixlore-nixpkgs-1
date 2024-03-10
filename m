From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin_0_6: init at 0.6
Date: Sun, 10 Mar 2024 23:44:52 +0000
Message-ID: <293337.rc1519013090@nixpkgs.nixlore.dev>
In-Reply-To: <293337.patch.9d056bd1ca89@nixpkgs.nixlore.dev>
References: <293337@nixpkgs.nixlore.dev> <293337.patch.9d056bd1ca89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293337#discussion_r1519013090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pangolin_0_6/package.nix b/pkgs/by-name/pa/pangolin_0_6/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +, xorg, ffmpeg_4, libjpeg, libpng, libtiff, eigen
> +, Carbon ? null, Cocoa ? null
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pangolin";
> +
> +  version = "v0.6";

versions in nixpkgs never contain the v prefix
