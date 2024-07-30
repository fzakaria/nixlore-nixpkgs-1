From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.botocore-stubs: 1.34.149 -> 1.34.150
Date: Tue, 30 Jul 2024 07:43:14 +0000
Message-ID: <331034.patch.9458baf3c51a@nixpkgs.nixlore.dev>
In-Reply-To: <331034@nixpkgs.nixlore.dev>
References: <331034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331034/commits/9458baf3c51a4c353fef97ded507774f05c2b5b9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore-stubs/default.nix b/pkgs/development/python-modules/botocore-stubs/default.nix
index c749c865f59f..da6b5c5b6623 100644
--- a/pkgs/development/python-modules/botocore-stubs/default.nix
+++ b/pkgs/development/python-modules/botocore-stubs/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "botocore-stubs";
-  version = "1.34.149";
+  version = "1.34.150";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "botocore_stubs";
     inherit version;
-    hash = "sha256-DXtB2XIGpZV+vJXjP3qGXTOMRARTWqpaHTLNP6XR6og=";
+    hash = "sha256-4jCOwfmD98k/wOQsG2D5HHV0a8tWSpy4JAx0L9fWSDo=";
   };
 
   nativeBuildInputs = [ poetry-core ];
