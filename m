From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.polyswarm-api: remove future
Date: Sat, 28 Jun 2025 22:01:25 +0000
Message-ID: <420863.patch.47c4458586a4@nixpkgs.nixlore.dev>
In-Reply-To: <420863@nixpkgs.nixlore.dev>
References: <420863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420863/commits/47c4458586a476b04dc1571017d67c7927ae6e9d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/polyswarm-api/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/polyswarm-api/default.nix b/pkgs/development/python-modules/polyswarm-api/default.nix
index 2d06de857abd..7a7a989d8eb1 100644
--- a/pkgs/development/python-modules/polyswarm-api/default.nix
+++ b/pkgs/development/python-modules/polyswarm-api/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  future,
   jsonschema,
   pytestCheckHook,
   python-dateutil,
@@ -27,12 +26,9 @@ buildPythonPackage rec {
     hash = "sha256-+oKhKn+wUnvKlNymY/vtXn0cHBMyawBNhOQRu0tYC/M=";
   };
 
-  pythonRelaxDeps = [ "future" ];
-
   build-system = [ setuptools ];
 
   dependencies = [
-    future
     jsonschema
     python-dateutil
     requests
