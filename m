From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.awsiotpythonsdk: 1.5.2 -> 1.5.4
Date: Thu, 15 Feb 2024 09:37:20 +0000
Message-ID: <288998.patch.24bb9cf8ea3a@nixpkgs.nixlore.dev>
In-Reply-To: <288998@nixpkgs.nixlore.dev>
References: <288998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288998/commits/24bb9cf8ea3ac0d752c9839bd7ddb950a6a1dc28
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/aws-iot-device-sdk-python/compare/refs/tags/v1.5.2...v1.5.4

Changelog: https://github.com/aws/aws-iot-device-sdk-python/releases/tag/v1.5.4
---
 pkgs/development/python-modules/awsiotpythonsdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awsiotpythonsdk/default.nix b/pkgs/development/python-modules/awsiotpythonsdk/default.nix
index 50a9d9506edd..20da74babff2 100644
--- a/pkgs/development/python-modules/awsiotpythonsdk/default.nix
+++ b/pkgs/development/python-modules/awsiotpythonsdk/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "awsiotpythonsdk";
-  version = "1.5.2";
+  version = "1.5.4";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "aws";
     repo = "aws-iot-device-sdk-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-GHMnDRxXkaKDTaawwPtMqa7EZJ8Y35+ScgtfEP9PJGs=";
+    hash = "sha256-TUNIWGal7NQy2qmHVTiw6eX4t/Yt3NnM3HHztBwMfoM=";
   };
 
   nativeBuildInputs = [
