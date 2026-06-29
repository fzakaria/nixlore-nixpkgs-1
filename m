From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freejoy-configurator-qt: init at 1.7.1b5
Date: Mon, 29 Jun 2026 22:30:43 +0000
Message-ID: <371548.rc3495065276@nixpkgs.nixlore.dev>
In-Reply-To: <371548.patch.bf415d38d0bf@nixpkgs.nixlore.dev>
References: <371548@nixpkgs.nixlore.dev> <371548.patch.bf415d38d0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371548#discussion_r3495065276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freejoy-configurator-qt/package.nix b/pkgs/by-name/fr/freejoy-configurator-qt/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  makeDesktopItem,
> +  copyDesktopItems,
> +  qtbase ? qt6.qtbase,
> +  wrapQtAppsHook ? qt6.wrapQtAppsHook,
> +  qmake ? qt6.qmake,

qt5 is on the move out, so please only add qt6
