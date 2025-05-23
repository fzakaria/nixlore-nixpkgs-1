From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kittysay: 0.8.0 -> 1.0.0
Date: Fri, 23 May 2025 19:51:54 +0000
Message-ID: <410288.patch.c69f98e885d4@nixpkgs.nixlore.dev>
In-Reply-To: <410288@nixpkgs.nixlore.dev>
References: <410288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410288/commits/c69f98e885d479c96f0f6350010415fb4acb2a19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kittysay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kittysay/package.nix b/pkgs/by-name/ki/kittysay/package.nix
index 7ab11b806168..ee8530ac611d 100644
--- a/pkgs/by-name/ki/kittysay/package.nix
+++ b/pkgs/by-name/ki/kittysay/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 let
-  version = "0.8.0";
+  version = "1.0.0";
 in
 rustPlatform.buildRustPackage {
   pname = "kittysay";
@@ -14,11 +14,11 @@ rustPlatform.buildRustPackage {
     owner = "uncenter";
     repo = "kittysay";
     rev = "v${version}";
-    hash = "sha256-ZYHrDBJ8cTqJAh2KUGSCsS1bY/emHRodPxZX2vxAhDs=";
+    hash = "sha256-y95Yh+kYcGkJVnVqwnLQV2oOTybj7d9qFYph0bovRIE=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-LIAXlOArm5V7Kbm82GDRs3XvMTgKjuOL2C+fQfEDwb4=";
+  cargoHash = "sha256-cCkPz/PymUDLxl7Ily4jC9ZnD5YaN6cyqlZg/vMg8sI=";
 
   meta = {
     description = "Cowsay, but with a cute kitty :3";
