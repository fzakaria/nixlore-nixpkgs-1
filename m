From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nibe: 2.13.0 -> 2.14.0
Date: Fri, 13 Dec 2024 12:21:14 +0000
Message-ID: <364896.patch.9d59a4cfbe01@nixpkgs.nixlore.dev>
In-Reply-To: <364896@nixpkgs.nixlore.dev>
References: <364896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364896/commits/9d59a4cfbe01a2f79bcf4b7cf7143b8bc6ef2df9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yozik04/nibe/compare/refs/tags/2.13.0...2.14.0

Changelog: https://github.com/yozik04/nibe/releases/tag/2.14.0
---
 pkgs/development/python-modules/nibe/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nibe/default.nix b/pkgs/development/python-modules/nibe/default.nix
index b1538e871a66..18c0afefda90 100644
--- a/pkgs/development/python-modules/nibe/default.nix
+++ b/pkgs/development/python-modules/nibe/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "nibe";
-  version = "2.13.0";
+  version = "2.14.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -28,9 +28,11 @@ buildPythonPackage rec {
     owner = "yozik04";
     repo = "nibe";
     rev = "refs/tags/${version}";
-    hash = "sha256-azAVvVAlG74wgH/96+sc6S9XQLRFZgR4aU6d4gy43PQ=";
+    hash = "sha256-qk2RUGutzxpoEriTa08W2aDQ1c4y2DzNHMx4K1IW5RQ=";
   };
 
+  pythonRelaxDeps = [ "async-modbus" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
