From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Mon, 11 Nov 2024 17:47:17 +0000
Message-ID: <354936.rc1837015906@nixpkgs.nixlore.dev>
In-Reply-To: <354936.rc1836705157@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev> <354936.rc1836705157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#discussion_r1837015906
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
> @@ -8,14 +8,79 @@ let
> [...]
> +  # --enable-gmp # not supported by our ffmpeg drv
> +  withDoc = false;
> +  buildFfplay = false;
> +  withXcb = false;
> +  withSdl2 = false;
> +  withXlib = false;
> +  withGPL = true;
> +  withVersion3 = true;

Those two are not enabled by barebones only in headless and up.
