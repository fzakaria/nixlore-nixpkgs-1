From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aioairzone-cloud: 0.4.7 -> 0.5.0
Date: Fri, 05 Apr 2024 14:27:01 +0000
Message-ID: <301860.patch.a4dcd1fab18e@nixpkgs.nixlore.dev>
In-Reply-To: <301860@nixpkgs.nixlore.dev>
References: <301860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301860/commits/a4dcd1fab18e1929930dcc96d829260cd6dc5cf1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Noltari/aioairzone-cloud/compare/refs/tags/0.4.7...0.5.0

Changelog: https://github.com/Noltari/aioairzone-cloud/releases/tag/0.5.0
---
 pkgs/development/python-modules/aioairzone-cloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioairzone-cloud/default.nix b/pkgs/development/python-modules/aioairzone-cloud/default.nix
index c6c6e11e293f..cb0e32a0f3e7 100644
--- a/pkgs/development/python-modules/aioairzone-cloud/default.nix
+++ b/pkgs/development/python-modules/aioairzone-cloud/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "aioairzone-cloud";
-  version = "0.4.7";
+  version = "0.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "Noltari";
     repo = "aioairzone-cloud";
     rev = "refs/tags/${version}";
-    hash = "sha256-DIWRYGDdK/wq1TrPSo9I1oZv5jX4rY4z+u7CTwJtyts=";
+    hash = "sha256-3NUw6aGjSno7nB/f4D2cOJajFbAVRY5hr6/Sn7iG/Yc=";
   };
 
   build-system = [ setuptools ];
