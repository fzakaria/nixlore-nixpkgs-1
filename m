From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pikpaktui: 0.0.69 -> 0.0.71
Date: Sat, 12 Dec 2026 18:03:00 +0000
Message-ID: <601446.patch.047ab9772b72@nixpkgs.nixlore.dev>
In-Reply-To: <601446@nixpkgs.nixlore.dev>
References: <601446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601446/commits/047ab9772b727d835d4755e7de5ff405eb9f0de8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pikpaktui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pikpaktui/package.nix b/pkgs/by-name/pi/pikpaktui/package.nix
index 2c6b0fdf2b7b..a7c1ffdb7a1f 100644
--- a/pkgs/by-name/pi/pikpaktui/package.nix
+++ b/pkgs/by-name/pi/pikpaktui/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pikpaktui";
-  version = "0.0.69";
+  version = "0.0.71";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -23,10 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Bengerthelorf";
     repo = "pikpaktui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sik2x/DkvQ2TKK4q7o4Md52G940Q5xbzxzEnFCbHMC4=";
+    hash = "sha256-ZAvmHJ/vyN6qjb+Lq2VTQbkzojyXsrKBCFoHnbhguOY=";
   };
 
-  cargoHash = "sha256-uAdszC084Q9wHwScnkQ057Ieeni13/n94inAYE+zWnY=";
+  cargoHash = "sha256-gX0Uxt0/9NoAN+rzRQEcYZRkjXxYNkATidzSn2xVRZQ=";
 
   nativeBuildInputs = [
     installShellFiles
