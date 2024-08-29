From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.tellduslive: 0.10.11 -> 0.10.12
Date: Thu, 29 Aug 2024 07:52:15 +0000
Message-ID: <338130.patch.82469d4f7f14@nixpkgs.nixlore.dev>
In-Reply-To: <338130@nixpkgs.nixlore.dev>
References: <338130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338130/commits/82469d4f7f1475faabe176cca05dd0e7db0896bf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/molobrakos/tellduslive/compare/v0.10.11...v0.10.12
---
 pkgs/development/python-modules/tellduslive/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tellduslive/default.nix b/pkgs/development/python-modules/tellduslive/default.nix
index 44fd11d24342..4ebfe1e62676 100644
--- a/pkgs/development/python-modules/tellduslive/default.nix
+++ b/pkgs/development/python-modules/tellduslive/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tellduslive";
-  version = "0.10.11";
+  version = "0.10.12";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "molobrakos";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0aqhj6fq2z2qb4jyk23ygjicf5nlj8lkya7blkyqb7jra5k1gyg0";
+    sha256 = "sha256-fWL+VSvoT+dT0jzD8DZEMxzTlqj4TYGCJPLpeui5q64=";
   };
 
   propagatedBuildInputs = [
