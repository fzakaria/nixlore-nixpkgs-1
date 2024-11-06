From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] eintopf.frontend: reformat
Date: Wed, 06 Nov 2024 06:19:55 +0000
Message-ID: <353955.patch.9f8d8481a455@nixpkgs.nixlore.dev>
In-Reply-To: <353955@nixpkgs.nixlore.dev>
References: <353955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353955/commits/9f8d8481a4555388a40620a2c00037122966e27e
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eintopf/frontend.nix | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ei/eintopf/frontend.nix b/pkgs/by-name/ei/eintopf/frontend.nix
index 28e545c17798..17b12546abe1 100644
--- a/pkgs/by-name/ei/eintopf/frontend.nix
+++ b/pkgs/by-name/ei/eintopf/frontend.nix
@@ -1,11 +1,12 @@
-{ stdenv
-, fetchYarnDeps
-, fixup-yarn-lock
-, yarn
-, src
-, version
-, nodejs
-, eintopf
+{
+  stdenv,
+  fetchYarnDeps,
+  fixup-yarn-lock,
+  yarn,
+  src,
+  version,
+  nodejs,
+  eintopf,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -57,6 +58,11 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    inherit (eintopf.meta) homepage description license maintainers;
+    inherit (eintopf.meta)
+      homepage
+      description
+      license
+      maintainers
+      ;
   };
 })
