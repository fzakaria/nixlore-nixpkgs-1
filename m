From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isisdl: init at 1.3.20
Date: Sat, 27 Jul 2024 11:05:18 +0000
Message-ID: <312629.rc1693940632@nixpkgs.nixlore.dev>
In-Reply-To: <312629.patch.62ec584ddfc7@nixpkgs.nixlore.dev>
References: <312629@nixpkgs.nixlore.dev> <312629.patch.62ec584ddfc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312629#discussion_r1693940632
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isisdl/package.nix b/pkgs/by-name/is/isisdl/package.nix
> @@ -0,0 +1,65 @@
> +{ lib
> +, fetchPypi
> +, python3Packages
> +, util-linux
> +, withFFmpeg ? false, ffmpeg

is `FFmpeg` such a big dependency that we need a feature flag and a separate package ( `isisdl-ffmpeg`)?
