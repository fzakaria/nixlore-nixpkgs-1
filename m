From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/32] python313Packages.boto3-stubs: 1.38.39 -> 1.38.41
Date: Thu, 19 Jun 2025 18:29:40 +0000
Message-ID: <418225.patch.ba5ed0def51d@nixpkgs.nixlore.dev>
In-Reply-To: <418225@nixpkgs.nixlore.dev>
References: <418225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418225/commits/ba5ed0def51d15c1f69ab41659eb4d732fd5d16b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 78d4b6492b56..6e67f24b84b8 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -359,7 +359,7 @@
 
 buildPythonPackage rec {
   pname = "boto3-stubs";
-  version = "1.38.39";
+  version = "1.38.41";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -367,7 +367,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit version;
-    hash = "sha256-pgZkcPl9pYEK/qptMAKMSxmMk2TJQYDcdkWXIkMhrhA=";
+    hash = "sha256-sUJHzEVbA+Or5uTD4uB0fOv7CjCvG54XCshyQpBc+pM=";
   };
 
   build-system = [ setuptools ];
