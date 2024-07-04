From: "Miika Tuominen" <miika.km.tuominen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-software: add glib-networking to fix screenshots
Date: Thu, 04 Jul 2024 13:31:10 +0000
Message-ID: <324559.patch.9786ed51fb9c@nixpkgs.nixlore.dev>
In-Reply-To: <324559@nixpkgs.nixlore.dev>
References: <324559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324559/commits/9786ed51fb9c4d2130b643550ad0073a8b8545ad
X-GitHub-Login: discapes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

required to display screenshots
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
