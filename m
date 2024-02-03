From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stepmania: fix `aarch64-linux` build by using libpng from nixpkgs
Date: Sat, 03 Feb 2024 04:28:13 +0000
Message-ID: <285946.rc1476948852@nixpkgs.nixlore.dev>
In-Reply-To: <285946.rc1476933741@nixpkgs.nixlore.dev>
References: <285946@nixpkgs.nixlore.dev> <285946.rc1476933741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285946#discussion_r1476948852
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/stepmania/default.nix b/pkgs/games/stepmania/default.nix
> @@ -11,6 +11,7 @@
>  , gtk2
>  , libmad
>  , libogg
> +, libpng

Huh... I wonder where it's pulling libpng from then? Maybe from the FFMPEG closure?

I added it to `buildInputs` to be explicit about it.
