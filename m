From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pylette: 4.0.0 -> 4.0.1
Date: Mon, 24 Mar 2025 00:58:23 +0000
Message-ID: <392561.patch.7775e13b7d74@nixpkgs.nixlore.dev>
In-Reply-To: <392561@nixpkgs.nixlore.dev>
References: <392561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392561/commits/7775e13b7d74f289fc7790fcd75d2757069ef52e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylette/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylette/default.nix b/pkgs/development/python-modules/pylette/default.nix
index 443295029ca0..b9384d824ee3 100644
--- a/pkgs/development/python-modules/pylette/default.nix
+++ b/pkgs/development/python-modules/pylette/default.nix
@@ -14,14 +14,14 @@
 }:
 buildPythonPackage rec {
   pname = "pylette";
-  version = "4.0.0";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qTipTip";
     repo = "Pylette";
     tag = version;
-    hash = "sha256-i8+QQpYoRfgoV9Nm/FvXSJV+TEvmaaPsPIeG+PU838Q=";
+    hash = "sha256-xIaNxSV7hxoaXDha0P+Mj40KY2fViFiw+uNpwXvdwnI=";
   };
 
   build-system = [
@@ -59,7 +59,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/qTipTip/Pylette/releases/tag/${version}";
+    changelog = "https://github.com/qTipTip/Pylette/releases/tag/${src.tag}";
     description = "Python library for extracting color palettes from images";
     homepage = "https://qtiptip.github.io/Pylette/";
     license = lib.licenses.mit;
