From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] syndicate_utils: 20250110 -> 20250422
Date: Tue, 22 Apr 2025 13:07:35 +0000
Message-ID: <400843.patch.ef73d7248f7b@nixpkgs.nixlore.dev>
In-Reply-To: <400843@nixpkgs.nixlore.dev>
References: <400843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400843/commits/ef73d7248f7b9cfe7cd7ff92a1b2803bdbca8624
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syndicate_utils/package.nix |  4 +--
 pkgs/by-name/sy/syndicate_utils/sbom.json   | 28 ++++++++++-----------
 2 files changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/sy/syndicate_utils/package.nix b/pkgs/by-name/sy/syndicate_utils/package.nix
index c3a0ffb93ab2..ee314bdb22bb 100644
--- a/pkgs/by-name/sy/syndicate_utils/package.nix
+++ b/pkgs/by-name/sy/syndicate_utils/package.nix
@@ -17,7 +17,7 @@ buildNimSbom (finalAttrs: {
     owner = "ehmry";
     repo = "syndicate_utils";
     rev = finalAttrs.version;
-    hash = "sha256-X8sb/2mkhVp0jJpTk9uYSDhAVui4jHl355amRCnkNhA=";
+    hash = "sha256-zHVL2A5mAZX73Xk6Pcs02wHCAVfsOYxDO8/yKX0FvBs=";
   };
 
   buildInputs = [
@@ -28,8 +28,6 @@ buildNimSbom (finalAttrs: {
     openssl
   ];
 
-  nimFlags = [ "--define:nimPreviewHashRef" ];
-
   meta = finalAttrs.src.meta // {
     description = "Utilities for the Syndicated Actor Model";
     homepage = "https://git.syndicate-lang.org/ehmry/syndicate_utils";
diff --git a/pkgs/by-name/sy/syndicate_utils/sbom.json b/pkgs/by-name/sy/syndicate_utils/sbom.json
index 46a8e74877cf..c524b9cb0ec9 100644
--- a/pkgs/by-name/sy/syndicate_utils/sbom.json
+++ b/pkgs/by-name/sy/syndicate_utils/sbom.json
@@ -6,8 +6,8 @@
       "type": "application",
       "bom-ref": "pkg:nim/syndicate_utils",
       "name": "syndicate_utils",
-      "description": "Utilites for Syndicated Actors and Synit",
-      "version": "20250110",
+      "description": "Utilities for Syndicated Actors and Synit",
+      "version": "20250422",
       "authors": [
         {
           "name": "Emery Hemingway"
@@ -96,7 +96,7 @@
       "version": "trunk",
       "externalReferences": [
         {
-          "url": "https://git.syndicate-lang.org/ehmry/syndicate-nim/archive/eb3c522f9f051ceeef4c8518820fcd90fe2a2c2d.tar.gz",
+          "url": "https://git.syndicate-lang.org/ehmry/syndicate-nim/archive/9c3dbbaa661dfc191ccb5be791a78cf977adec8b.tar.gz",
           "type": "source-distribution"
         },
         {
@@ -111,19 +111,19 @@
         },
         {
           "name": "nix:fod:path",
-          "value": "/nix/store/sg7dxaz3g2qgb2sp0lzyyl2iwddbxljl-source"
+          "value": "/nix/store/crza0j3plp9a0bw78cinyk6hwhn3llcf-source"
         },
         {
           "name": "nix:fod:rev",
-          "value": "eb3c522f9f051ceeef4c8518820fcd90fe2a2c2d"
+          "value": "9c3dbbaa661dfc191ccb5be791a78cf977adec8b"
         },
         {
           "name": "nix:fod:sha256",
-          "value": "1gjjybfgw99dm8m5i6nm5zsgs7bavkqw6pgia8pc4n41h4ppshiw"
+          "value": "08pa25f7d0x1228hmrpzn7g2jd1bwip4fvihvw4mx335ssx317kw"
         },
         {
           "name": "nix:fod:url",
-          "value": "https://git.syndicate-lang.org/ehmry/syndicate-nim/archive/eb3c522f9f051ceeef4c8518820fcd90fe2a2c2d.tar.gz"
+          "value": "https://git.syndicate-lang.org/ehmry/syndicate-nim/archive/9c3dbbaa661dfc191ccb5be791a78cf977adec8b.tar.gz"
         },
         {
           "name": "nix:fod:ref",
@@ -139,10 +139,10 @@
       "type": "library",
       "bom-ref": "pkg:nim/preserves",
       "name": "preserves",
-      "version": "20241221",
+      "version": "20250214",
       "externalReferences": [
         {
-          "url": "https://git.syndicate-lang.org/ehmry/preserves-nim/archive/c9f5806b153b2fd3ed8f868f8cf36cdbc25cd3d5.tar.gz",
+          "url": "https://git.syndicate-lang.org/ehmry/preserves-nim/archive/21480c2fd0a6cc6ecfd34fb532ed975b135b0b8e.tar.gz",
           "type": "source-distribution"
         },
         {
@@ -157,23 +157,23 @@
         },
         {
           "name": "nix:fod:path",
-          "value": "/nix/store/jr5la48ywfs0ghn5v5256rjqwyxzmd7a-source"
+          "value": "/nix/store/1d8nbd5nfqpl6l3c7c783h6r0gc47vwf-source"
         },
         {
           "name": "nix:fod:rev",
-          "value": "c9f5806b153b2fd3ed8f868f8cf36cdbc25cd3d5"
+          "value": "21480c2fd0a6cc6ecfd34fb532ed975b135b0b8e"
         },
         {
           "name": "nix:fod:sha256",
-          "value": "1fh8r9mhr3f4mf45fc1shnqfxdrdlif1nsvqd016ni16vmcvclmc"
+          "value": "136kr6pj5rv3184ykishbkmg86ss85nzygy5wc1lr9l0pgwx6936"
         },
         {
           "name": "nix:fod:url",
-          "value": "https://git.syndicate-lang.org/ehmry/preserves-nim/archive/c9f5806b153b2fd3ed8f868f8cf36cdbc25cd3d5.tar.gz"
+          "value": "https://git.syndicate-lang.org/ehmry/preserves-nim/archive/21480c2fd0a6cc6ecfd34fb532ed975b135b0b8e.tar.gz"
         },
         {
           "name": "nix:fod:ref",
-          "value": "20241221"
+          "value": "20250214"
         },
         {
           "name": "nix:fod:srcDir",
