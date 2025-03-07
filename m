From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python313Packages.referencing: 0.36.1 -> 0.36.2
Date: Fri, 07 Mar 2025 09:57:47 +0000
Message-ID: <387840.patch.5354a1985f74@nixpkgs.nixlore.dev>
In-Reply-To: <387840@nixpkgs.nixlore.dev>
References: <387840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387840/commits/5354a1985f7463f9dbd0e6c246c81ce2089c48dc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python-jsonschema/referencing/releases/tag/v0.36.2
---
 pkgs/development/python-modules/referencing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/referencing/default.nix b/pkgs/development/python-modules/referencing/default.nix
index 55a29aed8458..2283c7758de9 100644
--- a/pkgs/development/python-modules/referencing/default.nix
+++ b/pkgs/development/python-modules/referencing/default.nix
@@ -16,7 +16,7 @@
 let
   self = buildPythonPackage rec {
     pname = "referencing";
-    version = "0.36.1";
+    version = "0.36.2";
     pyproject = true;
 
     disabled = pythonOlder "3.8";
@@ -26,7 +26,7 @@ let
       repo = "referencing";
       tag = "v${version}";
       fetchSubmodules = true;
-      hash = "sha256-kMYn41tlBMPb2hMMwHg+o6sNrwp3CHRQwmBzQHsgG1I=";
+      hash = "sha256-VwViFiquacwJlELNDp01DRbtYQHOY4qXS2CjD7YmS6g=";
     };
 
     build-system = [
