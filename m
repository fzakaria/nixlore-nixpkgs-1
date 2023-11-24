From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <fdschonborn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] budgie.budgie-gsettings-overrides: Replace Magpie with Mutter
Date: Fri, 24 Nov 2023 03:39:41 +0000
Message-ID: <269553.patch.198e57d2dfc4@nixpkgs.nixlore.dev>
In-Reply-To: <269553@nixpkgs.nixlore.dev>
References: <269553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269553/commits/198e57d2dfc4a56afc419f465c5a56c729f71e8b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Magpie no longer provides the "org.gnome.mutter" settings schema.

Signed-off-by: Federico Damián Schonborn <fdschonborn@gmail.com>
---
 pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix b/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix
index e402f7045727..bd9e1b6024ef 100644
--- a/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix
+++ b/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix
@@ -4,7 +4,7 @@
 , budgie-desktop-view
 , glib
 , gsettings-desktop-schemas
-, magpie
+, gnome
 , mate
 , nixos-artwork
 , nixos-background-light ? nixos-artwork.wallpapers.nineish
@@ -63,7 +63,7 @@ let
       budgie-desktop
       budgie-desktop-view
       gsettings-desktop-schemas
-      magpie
+      gnome.mutter
   ] ++ extraGSettingsOverridePackages;
 
 in
