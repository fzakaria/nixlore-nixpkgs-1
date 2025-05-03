From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.polyfactory: 2.19.0 -> 2.21.0
Date: Sat, 03 May 2025 11:00:07 +0000
Message-ID: <403891.patch.7dd508ed6c18@nixpkgs.nixlore.dev>
In-Reply-To: <403891@nixpkgs.nixlore.dev>
References: <403891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403891/commits/7dd508ed6c18e5fd52364cb2940b6a5abf959859
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/polyfactory/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/polyfactory/default.nix b/pkgs/development/python-modules/polyfactory/default.nix
index cf306e040710..a2d7ea479114 100644
--- a/pkgs/development/python-modules/polyfactory/default.nix
+++ b/pkgs/development/python-modules/polyfactory/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "polyfactory";
-  version = "2.19.0";
+  version = "2.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "litestar-org";
     repo = "polyfactory";
     tag = "v${version}";
-    hash = "sha256-0VsH2J+vEk3cF7AYvirnXPupSLE2EGrp9FF+/EOWAbw=";
+    hash = "sha256-CoD0DIo3s7pzD9kobDPxLaxK8LZhqkXCIpzyR4fVJrg=";
   };
 
   build-system = [ hatchling ];
@@ -59,7 +59,7 @@ buildPythonPackage rec {
     homepage = "https://polyfactory.litestar.dev/";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
-    changelog = "https://github.com/litestar-org/polyfactory/releases/tag/v${version}";
+    changelog = "https://github.com/litestar-org/polyfactory/releases/tag/${src.tag}";
     description = "Simple and powerful factories for mock data generation";
     license = lib.licenses.mit;
   };
