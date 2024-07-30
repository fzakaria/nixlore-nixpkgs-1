From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.boto3-stubs: 1.34.149 -> 1.34.150
Date: Tue, 30 Jul 2024 07:43:13 +0000
Message-ID: <331034.patch.1d093bc13bae@nixpkgs.nixlore.dev>
In-Reply-To: <331034@nixpkgs.nixlore.dev>
References: <331034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331034/commits/1d093bc13baed1dede1483d9684b7be9c17131f1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index b68f49c2af5a..b841684c4b56 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -366,7 +366,7 @@
 
 buildPythonPackage rec {
   pname = "boto3-stubs";
-  version = "1.34.149";
+  version = "1.34.150";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -374,7 +374,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit version;
-    hash = "sha256-PetZsY/HPE++MyT8tSzDx9DMeJM41D4H4O/R7xvA2Yw=";
+    hash = "sha256-NcxqUmv4jOikBKp4qvkw4ZRO/Lqf57p91z6wAcPXfb4=";
   };
 
   build-system = [ setuptools ];
