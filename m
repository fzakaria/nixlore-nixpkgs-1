From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.grpc-google-iam-v1: refactor
Date: Sun, 18 May 2025 11:23:15 +0000
Message-ID: <408336.patch.b8b9eaee9be9@nixpkgs.nixlore.dev>
In-Reply-To: <408336@nixpkgs.nixlore.dev>
References: <408336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408336/commits/b8b9eaee9be9b0d087cc2a19f91490c1f6aa0fcb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update URLs
---
 .../python-modules/grpc-google-iam-v1/default.nix         | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/grpc-google-iam-v1/default.nix b/pkgs/development/python-modules/grpc-google-iam-v1/default.nix
index 15e398c0a778..47adf6c231dc 100644
--- a/pkgs/development/python-modules/grpc-google-iam-v1/default.nix
+++ b/pkgs/development/python-modules/grpc-google-iam-v1/default.nix
@@ -22,9 +22,9 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/packages/grpc-google-iam-v1";
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     grpcio
     googleapis-common-protos
   ];
@@ -43,8 +43,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "GRPC library for the google-iam-v1 service";
-    homepage = "https://github.com/googleapis/python-grpc-google-iam-v1";
-    changelog = "https://github.com/googleapis/python-grpc-google-iam-v1/releases/tag/${src.tag}";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/grpc-google-iam-v1";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/${src.tag}/packages/grpc-google-iam-v1/CHANGELOG.md";
     license = licenses.asl20;
     maintainers = [ ];
   };
