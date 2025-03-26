From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] python313Packages.atopile: 0.7.0 -> 0.8.2
Date: Wed, 26 Mar 2025 01:31:27 +0000
Message-ID: <393261.patch.b5b2ed13914c@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/b5b2ed13914c0cc7d945017925187410be853b51
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/atopile/atopile/releases/tag/v0.8.0
https://github.com/atopile/atopile/releases/tag/v0.8.1
https://github.com/atopile/atopile/releases/tag/v0.8.2
---
 pkgs/development/python-modules/atopile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index ebed4e7021d1..cffb66ce64c8 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -54,7 +54,7 @@
 
 buildPythonPackage rec {
   pname = "atopile";
-  version = "0.7.0";
+  version = "0.8.2";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -63,7 +63,7 @@ buildPythonPackage rec {
     owner = "atopile";
     repo = "atopile";
     tag = "v${version}";
-    hash = "sha256-aQtO9jJbdVSyEfIbyAABemLU//HeF+jZMDCLuSCPNGw=";
+    hash = "sha256-NnaPXNJAwLF9Q/5qqbZoz4nxfOIjnO5nefC7NnHZeWw=";
   };
 
   build-system = [
