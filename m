From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: 4.4.4 -> 4.4.5
Date: Thu, 01 Aug 2024 21:38:42 +0000
Message-ID: <331353.rc1700898945@nixpkgs.nixlore.dev>
In-Reply-To: <331353.patch.e53cf6ca74e8@nixpkgs.nixlore.dev>
References: <331353@nixpkgs.nixlore.dev> <331353.patch.e53cf6ca74e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331353#discussion_r1700898945
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -403,36 +403,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      })
> -      (fetchpatch2 {
> -        # Backport fix for binutils-2.41.
> -        name = "binutils-2.41.patch";
> -        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/effadce6c756247ea8bae32dc13bb3e6f464f0eb";
> -        hash = "sha256-vLSltvZVMcQ0CnkU0A29x6fJSywE8/aU+Mp9os8DZYY=";
> -      })
> -      # The upstream patch isn’t for ffmpeg 4, but it will apply with a few tweaks.

Just confirming: I guess they did backport it to FFmpeg 4 eventually?
