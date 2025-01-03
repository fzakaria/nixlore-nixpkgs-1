From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/55] python313Packages.guppy3: 3.1.4.post1 -> 3.1.5
Date: Fri, 03 Jan 2025 14:30:37 +0000
Message-ID: <370625.patch.d52453648837@nixpkgs.nixlore.dev>
In-Reply-To: <370625@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625/commits/d52453648837e535da388bfb8124bbfb792e7caf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zhuyifei1999/guppy3/compare/refs/tags/v3.1.4.post1...v3.1.5
---
 pkgs/development/python-modules/guppy3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/guppy3/default.nix b/pkgs/development/python-modules/guppy3/default.nix
index e5df11502afd..bd0c90ea8665 100644
--- a/pkgs/development/python-modules/guppy3/default.nix
+++ b/pkgs/development/python-modules/guppy3/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "guppy3";
-  version = "3.1.4.post1";
+  version = "3.1.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "zhuyifei1999";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-HHy57P6WEHZKygAbdjEh6XAApFlQueiYGr02eSQMWfc=";
+    hash = "sha256-hgJcy4DRfZL50dCcRv2a6GJPDabsUMfDtq7HCXXYYz8=";
   };
 
   nativeBuildInputs = [ setuptools ];
