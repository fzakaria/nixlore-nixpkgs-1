From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <fdschonborn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] budgie.budgie-desktop: Add dependency on Mutter
Date: Fri, 24 Nov 2023 03:39:43 +0000
Message-ID: <269553.patch.bf68ef906b42@nixpkgs.nixlore.dev>
In-Reply-To: <269553@nixpkgs.nixlore.dev>
References: <269553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269553/commits/bf68ef906b422ed198fdb077c10c88d4128fef9d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Magpie no longer provides the "org.gnome.mutter" settings schema.

Signed-off-by: Federico Damián Schonborn <fdschonborn@gmail.com>
---
 pkgs/desktops/budgie/budgie-desktop/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/budgie/budgie-desktop/default.nix b/pkgs/desktops/budgie/budgie-desktop/default.nix
index 8c07bcab6ab3..04263c99a74f 100644
--- a/pkgs/desktops/budgie/budgie-desktop/default.nix
+++ b/pkgs/desktops/budgie/budgie-desktop/default.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnome-menus
     gnome.gnome-bluetooth_1_0
     gnome.gnome-settings-daemon
+    gnome.mutter
     gnome.zenity
     graphene
     gtk3
