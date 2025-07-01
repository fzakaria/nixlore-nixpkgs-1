From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aravis: 0.8.34 -> 0.8.35
Date: Tue, 01 Jul 2025 10:17:17 +0000
Message-ID: <421452.patch.a12acc270878@nixpkgs.nixlore.dev>
In-Reply-To: <421452@nixpkgs.nixlore.dev>
References: <421452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421452/commits/a12acc270878ae69b42332e11c6de14eb99dacde
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AravisProject/aravis/releases/tag/0.8.35
---
 pkgs/by-name/ar/aravis/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/aravis/package.nix b/pkgs/by-name/ar/aravis/package.nix
index 5447efb9e304..a16eb1fb6600 100644
--- a/pkgs/by-name/ar/aravis/package.nix
+++ b/pkgs/by-name/ar/aravis/package.nix
@@ -30,13 +30,13 @@ assert enableViewer -> wrapGAppsHook3 != null;
 
 stdenv.mkDerivation rec {
   pname = "aravis";
-  version = "0.8.34";
+  version = "0.8.35";
 
   src = fetchFromGitHub {
     owner = "AravisProject";
     repo = "aravis";
     tag = version;
-    hash = "sha256-6tCV2QyzlMNnkXlRz41JT05FeBcRckHXM50VGY5/BnM=";
+    hash = "sha256-RRIYZHtljZ44s1kmmUI1KMx92+PLLI/eCJRs4m0+egg=";
   };
 
   outputs = [
@@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
     '';
     # the documentation is the best working homepage that's not the Github repo
     homepage = "https://aravisproject.github.io/docs/aravis-0.8";
-    license = lib.licenses.lgpl2;
+    license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ tpw_rules ];
     platforms = lib.platforms.unix;
   };
