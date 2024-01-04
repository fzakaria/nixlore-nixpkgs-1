From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.20.0 -> unstable-2023-12-29, add Qt6 support
Date: Thu, 04 Jan 2024 15:05:41 +0000
Message-ID: <278680.rc1441868107@nixpkgs.nixlore.dev>
In-Reply-To: <278680.rc1441863319@nixpkgs.nixlore.dev>
References: <278680@nixpkgs.nixlore.dev> <278680.rc1441863319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278680#discussion_r1441868107
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
> @@ -1,48 +1,32 @@
> -{ mkDerivation, lib, fetchFromGitHub, fetchpatch
> -, cmake, extra-cmake-modules, pkg-config, qttools
> -, libxcb, libXau, pam, qtbase, qtdeclarative, qtquickcontrols2, systemd, xkeyboardconfig
> +{ stdenv, lib, fetchFromGitHub
> +, cmake, pkg-config, qttools
> +, libxcb, libXau, pam, qtbase, wrapQtAppsHook, qtdeclarative
> +, qtquickcontrols2 ? null, systemd, xkeyboardconfig

In 6, QQC2 is part of qtbase.
