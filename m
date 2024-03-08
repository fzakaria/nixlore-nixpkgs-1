From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] deepin desktop environment: Minor update
Date: Fri, 08 Mar 2024 10:53:18 +0000
Message-ID: <272406.rc1517564516@nixpkgs.nixlore.dev>
In-Reply-To: <272406.rc1513426460@nixpkgs.nixlore.dev>
References: <272406@nixpkgs.nixlore.dev> <272406.rc1513426460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272406#discussion_r1517564516
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, pkgs, config, libsForQt5 }:
> +{ lib, pkgs, config, libsForQt5, qt6Packages }:

Only `dde-application-manager` use qt6 so far

There are currently some new projects that only support qt6, such as `dde-shell`, `treeland`, they will take the place of `dde-dock`, `deepin-kwin`. But still under early development

The latest version of dde-launchpad supports qt 6, but it need qt >= 6.7 for [this patch](https://codereview.qt-project.org/c/qt/qtdeclarative/+/414503), so I still use qt5 to build launchpad
