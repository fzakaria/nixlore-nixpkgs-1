From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.es-client: 8.13.1 -> 8.13.3
Date: Sun, 28 Apr 2024 08:30:26 +0000
Message-ID: <307423.patch.2941d91d3ea9@nixpkgs.nixlore.dev>
In-Reply-To: <307423@nixpkgs.nixlore.dev>
References: <307423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307423/commits/2941d91d3ea94ab34b86b47a3bb24e0e0fa54fc5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/untergeek/es_client/compare/refs/tags/v8.13.1...v8.13.3

Changelog: https://github.com/untergeek/es_client/releases/tag/v8.13.3
---
 pkgs/development/python-modules/es-client/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/es-client/default.nix b/pkgs/development/python-modules/es-client/default.nix
index 3204da1d5a97..0875f1bfd2ff 100644
--- a/pkgs/development/python-modules/es-client/default.nix
+++ b/pkgs/development/python-modules/es-client/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   certifi,
   click,
+  dotmap,
   ecs-logging,
   elastic-transport,
   elasticsearch8,
@@ -21,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "es-client";
-  version = "8.13.1";
+  version = "8.13.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -30,7 +31,7 @@ buildPythonPackage rec {
     owner = "untergeek";
     repo = "es_client";
     rev = "refs/tags/v${version}";
-    hash = "sha256-4v9SRWVG9p4kCob4C3by2JxNqX6L3yMHpbnMYEAM7A0=";
+    hash = "sha256-aJ7BDS/0qi7NsFQBRxkMYXbOLhH0P/IRKhJHysowcvk=";
   };
 
   pythonRelaxDeps = true;
@@ -42,6 +43,7 @@ buildPythonPackage rec {
   dependencies = [
     certifi
     click
+    dotmap
     ecs-logging
     elastic-transport
     elasticsearch8
