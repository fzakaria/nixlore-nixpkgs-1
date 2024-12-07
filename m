From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] deepin.dde-gsettings-schemas: remove deepin-movie-reborn
Date: Sat, 07 Dec 2024 23:48:02 +0000
Message-ID: <362977.patch.455c99c9b6c8@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977/commits/455c99c9b6c8b9da7c605323929fd5ee88a96ebd
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

deepin-movie-reborn has mark as broken
---
 pkgs/desktops/deepin/core/dde-gsettings-schemas/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/deepin/core/dde-gsettings-schemas/default.nix b/pkgs/desktops/deepin/core/dde-gsettings-schemas/default.nix
index cb6b0acded83..459306bd1c76 100644
--- a/pkgs/desktops/deepin/core/dde-gsettings-schemas/default.nix
+++ b/pkgs/desktops/deepin/core/dde-gsettings-schemas/default.nix
@@ -8,7 +8,6 @@
   dde-file-manager,
   dde-tray-loader,
   deepin-desktop-schemas,
-  deepin-movie-reborn,
   deepin-system-monitor,
   gsettings-desktop-schemas,
   extraGSettingsOverrides ? "",
@@ -23,7 +22,6 @@ let
     dde-file-manager
     dde-tray-loader
     deepin-desktop-schemas
-    deepin-movie-reborn
     deepin-system-monitor
     gsettings-desktop-schemas # dde-appearance need org.gnome.desktop.background
   ] ++ extraGSettingsOverridePackages;
