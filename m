From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckb-next: Fix udev rule
Date: Sat, 13 Apr 2024 23:37:05 +0000
Message-ID: <303919.rc1564320541@nixpkgs.nixlore.dev>
In-Reply-To: <303919.patch.671d051a48c7@nixpkgs.nixlore.dev>
References: <303919@nixpkgs.nixlore.dev> <303919.patch.671d051a48c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303919#discussion_r1564320541
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
> @@ -1,6 +1,6 @@
>  { lib, wrapQtAppsHook, fetchFromGitHub, substituteAll, udev, stdenv
>  , pkg-config, qtbase, cmake, zlib, kmod, libXdmcp, qttools, qtx11extras, libdbusmenu
> -, withPulseaudio ? stdenv.isLinux, libpulseaudio, quazip
> +, withPulseaudio ? stdenv.isLinux, libpulseaudio, quazip, gnused

Not exclusive to withPulseaudio so move it to the previous line
