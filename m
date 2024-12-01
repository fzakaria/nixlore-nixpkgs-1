From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_05/14]_file-roller:_44.3_=E2=86=92_44.4?=
Date: Sun, 01 Dec 2024 15:01:29 +0000
Message-ID: <360787.patch.af6f153f5495@nixpkgs.nixlore.dev>
In-Reply-To: <360787@nixpkgs.nixlore.dev>
References: <360787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360787/commits/af6f153f5495725b57f4eea65495598c365abdc4
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/file-roller/-/compare/44.3...44.4

* use_native_appchooser is disabled by default.
* libhandy is for GTK 3.
---
 pkgs/by-name/fi/file-roller/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fi/file-roller/package.nix b/pkgs/by-name/fi/file-roller/package.nix
index 91c463802353..5de8f9f14f46 100644
--- a/pkgs/by-name/fi/file-roller/package.nix
+++ b/pkgs/by-name/fi/file-roller/package.nix
@@ -16,20 +16,18 @@
 , gnome
 , gtk4
 , libadwaita
-, libhandy
 , json-glib
 , libarchive
-, libportal-gtk4
 , nautilus
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "file-roller";
-  version = "44.3";
+  version = "44.4";
 
   src = fetchurl {
     url = "mirror://gnome/sources/file-roller/${lib.versions.major finalAttrs.version}/file-roller-${finalAttrs.version}.tar.xz";
-    hash = "sha256-BMinRiX+yEJn/exAMGr7QQS9My2FBh4NNtSrBTOt+ko=";
+    hash = "sha256-uMMJ2jqnhMcZVYw0ZkAjePSj1sro7XfPaEmqzVbOuew=";
   };
 
   nativeBuildInputs = [
@@ -50,10 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk4
     libadwaita
-    libhandy
     json-glib
     libarchive
-    libportal-gtk4
     nautilus
   ];
 
