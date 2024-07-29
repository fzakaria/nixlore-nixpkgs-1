From: "Miika Tuominen" <miika.km.tuominen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-software: add glib-networking to fix screenshots
Date: Mon, 29 Jul 2024 20:43:57 +0000
Message-ID: <330933.patch.f1fbf61d0bab@nixpkgs.nixlore.dev>
In-Reply-To: <330933@nixpkgs.nixlore.dev>
References: <330933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330933/commits/f1fbf61d0bab897e7b8bc2ab0671448b36e28e68
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

required to display screenshots

(cherry picked from commit 9786ed51fb9c4d2130b643550ad0073a8b8545ad)
---
 pkgs/desktops/gnome/core/gnome-software/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome/core/gnome-software/default.nix b/pkgs/desktops/gnome/core/gnome-software/default.nix
index bca1ea13b5e3..c9e2da37cc93 100644
--- a/pkgs/desktops/gnome/core/gnome-software/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-software/default.nix
@@ -28,6 +28,7 @@
 , libxmlb
 , malcontent
 , json-glib
+, glib-networking
 , libsecret
 , valgrind-light
 , docbook-xsl-nons
@@ -78,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk4
     glib
+    glib-networking
     packagekit
     appstream
     libsoup_3
