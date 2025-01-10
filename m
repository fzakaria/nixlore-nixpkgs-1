From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.garminconnect: 0.2.23 -> 0.2.25
Date: Fri, 10 Jan 2025 07:55:48 +0000
Message-ID: <372585.patch.0b7aa6a65321@nixpkgs.nixlore.dev>
In-Reply-To: <372585@nixpkgs.nixlore.dev>
References: <372585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372585/commits/0b7aa6a6532105c6e1755c9273d39768db1cabe6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cyberjunky/python-garminconnect/releases/tag/0.2.25
---
 pkgs/development/python-modules/garminconnect/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/garminconnect/default.nix b/pkgs/development/python-modules/garminconnect/default.nix
index 59203e1ef362..cee048cbaa87 100644
--- a/pkgs/development/python-modules/garminconnect/default.nix
+++ b/pkgs/development/python-modules/garminconnect/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "garminconnect";
-  version = "0.2.23";
+  version = "0.2.25";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -20,9 +20,11 @@ buildPythonPackage rec {
     owner = "cyberjunky";
     repo = "python-garminconnect";
     tag = version;
-    hash = "sha256-rY3jIrCl5y2Pyw7qakUuMtdPTR7e61n5pScPavvBtbM=";
+    hash = "sha256-V+i+e1McE9YFVuq2fuQtD3RKTHw9u3u0bZ2zCi9yZCM=";
   };
 
+  pythonRelaxDeps = [ "withings-sync" ];
+
   build-system = [ pdm-backend ];
 
   dependencies = [
