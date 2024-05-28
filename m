From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-control-center: Add missing dependency
Date: Tue, 28 May 2024 07:10:28 +0000
Message-ID: <315277.patch.38a8ee094fc0@nixpkgs.nixlore.dev>
In-Reply-To: <315277@nixpkgs.nixlore.dev>
References: <315277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315277/commits/38a8ee094fc0fea66c95a979be7803c75144af3a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was previously propagated by mutter.
(e6719289cdd68c290fa076a6409a2d89535ade5e)

(cherry picked from commit 63197e9e3d123ec27dbaa7a1696c04e30cab1ccb)
---
 pkgs/desktops/gnome/core/gnome-control-center/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome/core/gnome-control-center/default.nix b/pkgs/desktops/gnome/core/gnome-control-center/default.nix
index b3b5d2594d21..338fa59a2a80 100644
--- a/pkgs/desktops/gnome/core/gnome-control-center/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-control-center/default.nix
@@ -28,6 +28,7 @@
 , gst_all_1
 , gtk4
 , ibus
+, json-glib
 , libgtop
 , libgudev
 , libadwaita
@@ -122,6 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
     gsound
     gtk4
     ibus
+    json-glib
     libepoxy
     libgtop
     libgudev
