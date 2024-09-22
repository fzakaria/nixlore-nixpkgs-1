From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] plantuml-c4: 2.8.0 -> 2.10.0
Date: Sun, 22 Sep 2024 14:47:02 +0000
Message-ID: <343735.patch.5483308d3330@nixpkgs.nixlore.dev>
In-Reply-To: <343735@nixpkgs.nixlore.dev>
References: <343735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343735/commits/5483308d3330259ff919da0ef9b5632cf32418b9
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/plantuml-stdlib/C4-PlantUML/releases/tag/v2.10.0
https://github.com/plantuml-stdlib/C4-PlantUML/compare/v2.8.0...v2.10.0

https://github.com/tupadr3/plantuml-icon-font-sprites/releases/tag/v3.0.0
https://github.com/tupadr3/plantuml-icon-font-sprites/compare/fa3f885dbd45c9cd0cdf6c0e5e4fb51ec8b76582...v3.0.0
---
 pkgs/by-name/pl/plantuml-c4/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pl/plantuml-c4/package.nix b/pkgs/by-name/pl/plantuml-c4/package.nix
index b28d13d1a788..b1028c2d7dab 100644
--- a/pkgs/by-name/pl/plantuml-c4/package.nix
+++ b/pkgs/by-name/pl/plantuml-c4/package.nix
@@ -21,13 +21,13 @@
 
 let
   c4-lib = fetchzip {
-    url = "https://github.com/plantuml-stdlib/C4-PlantUML/archive/refs/tags/v2.8.0.zip";
-    hash = "sha256-pGtTFg7HcAFYPrjd+CAaxS4C6Cqaj94aq45v3NpiAxM=";
+    url = "https://github.com/plantuml-stdlib/C4-PlantUML/archive/refs/tags/v2.10.0.zip";
+    hash = "sha256-p9Njb7VauXVf6yOBDQrO9mS+za9NntFUCK5tig0mH3U=";
   };
 
   sprites = fetchzip {
-    url = "https://github.com/tupadr3/plantuml-icon-font-sprites/archive/fa3f885dbd45c9cd0cdf6c0e5e4fb51ec8b76582.zip";
-    hash = "sha256-lt9+NNMIaZSkKNsGyHoqXUCTlKmZFGfNYYGjer6X0Xc=";
+    url = "https://github.com/tupadr3/plantuml-icon-font-sprites/archive/refs/tags/v3.0.0.zip";
+    hash = "sha256-I/cR1VPR7aKyTZF9X/4GkgcxV9+sLgNpTZugvCy0Dvs=";
   };
 
   # In order to pre-fix the plantuml.jar parameter with the argument
@@ -52,7 +52,7 @@ in
 
 stdenv.mkDerivation {
   pname = "plantuml-c4";
-  version = "2.8.0";
+  version = "2.10.0";
 
   nativeBuildInputs = [ makeWrapper ];
 
