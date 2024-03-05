From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] deepin desktop environment: Minor update
Date: Tue, 05 Mar 2024 20:09:24 +0000
Message-ID: <272406.rc1513426460@nixpkgs.nixlore.dev>
In-Reply-To: <272406.patch.370f844256ba@nixpkgs.nixlore.dev>
References: <272406@nixpkgs.nixlore.dev> <272406.patch.370f844256ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272406#discussion_r1513426460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, pkgs, config, libsForQt5 }:
> +{ lib, pkgs, config, libsForQt5, qt6Packages }:

Are not all upgraded to qt6?
