From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.apptools: 5.2.1 -> 5.3.0
Date: Wed, 17 Jul 2024 05:01:46 +0000
Message-ID: <327811.patch.0949731b70aa@nixpkgs.nixlore.dev>
In-Reply-To: <327811@nixpkgs.nixlore.dev>
References: <327811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327811/commits/0949731b70aa58a9d5d4c29c184a9d262676e9a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apptools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apptools/default.nix b/pkgs/development/python-modules/apptools/default.nix
index 60360301a09b..afd42b5aca1b 100644
--- a/pkgs/development/python-modules/apptools/default.nix
+++ b/pkgs/development/python-modules/apptools/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "apptools";
-  version = "5.2.1";
+  version = "5.3.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-xiaPXfzzCIvK92oAA+ULd3TQG1JY1xmbQQtIUv8iRuM=";
+    hash = "sha256-MFgL9ioNXdYW7dXiuZWCJ2M/NctVfGhgRSpWgJ5r1Wc=";
   };
 
   propagatedBuildInputs = [
