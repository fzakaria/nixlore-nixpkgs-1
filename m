From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.rioxarray: 0.18.1 -> 0.18.2
Date: Wed, 22 Jan 2025 11:43:42 +0000
Message-ID: <375797.patch.d3fb87c23e1f@nixpkgs.nixlore.dev>
In-Reply-To: <375797@nixpkgs.nixlore.dev>
References: <375797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375797/commits/d3fb87c23e1fc81abf0c6e573385fb007e648ee0
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/corteva/rioxarray/releases/tag/0.18.2
---
 pkgs/development/python-modules/rioxarray/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rioxarray/default.nix b/pkgs/development/python-modules/rioxarray/default.nix
index 79130dea6410..21000c1241b0 100644
--- a/pkgs/development/python-modules/rioxarray/default.nix
+++ b/pkgs/development/python-modules/rioxarray/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "rioxarray";
-  version = "0.18.1";
+  version = "0.18.2";
   pyproject = true;
   disabled = pythonOlder "3.10";
 
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "corteva";
     repo = "rioxarray";
     tag = version;
-    hash = "sha256-0YsGu8JuYrb6lWuC3RQ4jCkulxxFpnd0eaRajCwtFHo=";
+    hash = "sha256-HNtMLY83e6MQakIlmsJohmhjDWiM5/hqq25qSY1dPBw=";
   };
 
   patches = [
@@ -72,7 +72,7 @@ buildPythonPackage rec {
   meta = {
     description = "geospatial xarray extension powered by rasterio";
     homepage = "https://corteva.github.io/rioxarray/";
-    changelog = "https://github.com/corteva/rioxarray/releases/tag/${version}";
+    changelog = "https://github.com/corteva/rioxarray/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = lib.teams.geospatial.members;
   };
