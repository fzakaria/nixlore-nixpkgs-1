From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpaperd: 1.0.1 -> 1.1.0
Date: Wed, 20 Nov 2024 18:48:38 +0000
Message-ID: <357623.patch.bb0a31f7c471@nixpkgs.nixlore.dev>
In-Reply-To: <357623@nixpkgs.nixlore.dev>
References: <357623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357623/commits/bb0a31f7c4712fe62ef63f4fd9d57b99d16c3380
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpaperd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wp/wpaperd/package.nix b/pkgs/by-name/wp/wpaperd/package.nix
index fce9bc27cd85..c46558782cf6 100644
--- a/pkgs/by-name/wp/wpaperd/package.nix
+++ b/pkgs/by-name/wp/wpaperd/package.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wpaperd";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "danyspin97";
     repo = "wpaperd";
     rev = version;
-    hash = "sha256-5riZ/6yjgsW++SUIyJP5rFG65tkjJKgtvDLIGaoiHN0=";
+    hash = "sha256-JsL1r86iyPtPHws7ng7xfdUtcckYRHeHayhYvaNPjy0=";
   };
 
-  cargoHash = "sha256-EkCGLxUQeSCR88Y95Hog9TAjpYMmZHlOqEM//ENiCco=";
+  cargoHash = "sha256-zwzrtflOuOg2m0xuZjUesTtszvRwpko0mi8EjbqAA0g=";
 
   nativeBuildInputs = [
     pkg-config
