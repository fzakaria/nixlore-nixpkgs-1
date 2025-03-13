From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python313Packages.types-deprecated: 1.2.15.20241117 -> 1.2.15.20250304
Date: Thu, 13 Mar 2025 18:13:17 +0000
Message-ID: <389579.patch.6d085e0dffc5@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/6d085e0dffc542aa36c81289930fd52ba13b5655
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-deprecated/default.nix        | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/types-deprecated/default.nix b/pkgs/development/python-modules/types-deprecated/default.nix
index 3d26a47ee404..e6cde7039037 100644
--- a/pkgs/development/python-modules/types-deprecated/default.nix
+++ b/pkgs/development/python-modules/types-deprecated/default.nix
@@ -7,16 +7,16 @@
 
 buildPythonPackage rec {
   pname = "types-deprecated";
-  version = "1.2.15.20241117";
+  version = "1.2.15.20250304";
   pyproject = true;
 
   src = fetchPypi {
-    pname = "types-Deprecated";
+    pname = "types_deprecated";
     inherit version;
-    hash = "sha256-kkACyLf93sUbpJSXiKcCQRouNjbNmyozq9juEZcB134=";
+    hash = "sha256-wykDBVMCneXMbLMPJpwR9OAOWYxCQSkBefY82n0z9xk=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   # Modules has no tests
   doCheck = false;
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Typing stubs for Deprecated";
     homepage = "https://pypi.org/project/types-Deprecated/";
-    license = with licenses; [ asl20 ];
+    license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
 }
