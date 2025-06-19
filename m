From: "crav0" <pabllo@crav0.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] badwolf default.nix format
Date: Thu, 19 Jun 2025 12:31:39 +0000
Message-ID: <418145.patch.82908ffcd939@nixpkgs.nixlore.dev>
In-Reply-To: <418145@nixpkgs.nixlore.dev>
References: <418145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418145/commits/82908ffcd9397ba7f82696ab8c5e82f0653b8036
X-GitHub-Login: pcrav0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/badwolf/default.nix   | 33 +++++++++++--------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/browsers/badwolf/default.nix b/pkgs/applications/networking/browsers/badwolf/default.nix
index 32a8c9cac961..dcd661d2b9d9 100644
--- a/pkgs/applications/networking/browsers/badwolf/default.nix
+++ b/pkgs/applications/networking/browsers/badwolf/default.nix
@@ -1,14 +1,15 @@
-{ lib
-, stdenv
-, fetchgit
-, ninja
-, pkg-config
-, ed
-, wrapGAppsHook3
-, webkitgtk_4_1
-, libxml2
-, glib-networking
-, gettext
+{
+  lib,
+  stdenv,
+  fetchgit,
+  ninja,
+  pkg-config,
+  ed,
+  wrapGAppsHook3,
+  webkitgtk_4_1,
+  libxml2,
+  glib-networking,
+  gettext,
 }:
 
 stdenv.mkDerivation rec {
@@ -42,8 +43,14 @@ stdenv.mkDerivation rec {
     description = "Minimalist and privacy-oriented WebKitGTK+ browser";
     mainProgram = "badwolf";
     homepage = "https://hacktivis.me/projects/badwolf";
-    license = with licenses; [ bsd3 cc-by-sa-40 ];
+    license = with licenses; [
+      bsd3
+      cc-by-sa-40
+    ];
     platforms = platforms.linux;
-    maintainers = with maintainers; [ laalsaas aleksana ];
+    maintainers = with maintainers; [
+      laalsaas
+      aleksana
+    ];
   };
 }
