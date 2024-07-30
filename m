From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {qt5,qt6}.qtwebengine: add patches for FFmpeg 7
Date: Tue, 30 Jul 2024 20:20:26 +0000
Message-ID: <330648.rc1697532685@nixpkgs.nixlore.dev>
In-Reply-To: <330648.patch.d2225a1ce36c@nixpkgs.nixlore.dev>
References: <330648@nixpkgs.nixlore.dev> <330648.patch.d2225a1ce36c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330648#discussion_r1697532685
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -907,7 +913,7 @@ stdenv.mkDerivation (finalAttrs: {
>      platforms = platforms.all;
>      # See https://github.com/NixOS/nixpkgs/pull/295344#issuecomment-1992263658
>      broken = stdenv.hostPlatform.isMinGW && stdenv.hostPlatform.is64bit;
> -    maintainers = with maintainers; [ atemu jopejoe1 ];
> +    maintainers = with maintainers; [ atemu jopejoe1 emily ];

Thanks :)
