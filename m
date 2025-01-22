From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python3Packages.tabledata: 1.3.3 -> 1.3.4
Date: Wed, 22 Jan 2025 11:44:57 +0000
Message-ID: <375797.patch.6986d1293f28@nixpkgs.nixlore.dev>
In-Reply-To: <375797@nixpkgs.nixlore.dev>
References: <375797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375797/commits/6986d1293f2893a79392225613c50585e3201ff8
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/thombashi/tabledata/releases/tag/v1.3.4
---
 pkgs/development/python-modules/tabledata/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tabledata/default.nix b/pkgs/development/python-modules/tabledata/default.nix
index 84dcccfdec0e..c995f8b36a1d 100644
--- a/pkgs/development/python-modules/tabledata/default.nix
+++ b/pkgs/development/python-modules/tabledata/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "tabledata";
-  version = "1.3.3";
+  version = "1.3.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "thombashi";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-84KrXnks76mvIjcEeQPpwd8rPO5SMbH/jfqERaFTrWo=";
+    hash = "sha256-kZAEKUOcxb3fK3Oh6+4byJJlB/xzDAEGNpUDEKyVkhs=";
   };
 
   propagatedBuildInputs = [
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/thombashi/tabledata";
     description = "Library to represent tabular data";
-    changelog = "https://github.com/thombashi/tabledata/releases/tag/v${version}";
+    changelog = "https://github.com/thombashi/tabledata/releases/tag/${src.tag}";
     maintainers = with maintainers; [ genericnerdyusername ];
     license = licenses.mit;
   };
