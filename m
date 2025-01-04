From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.guppy3: 3.1.4.post1 -> 3.1.5
Date: Sat, 04 Jan 2025 21:40:30 +0000
Message-ID: <370979.patch.17185e82380b@nixpkgs.nixlore.dev>
In-Reply-To: <370979@nixpkgs.nixlore.dev>
References: <370979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370979/commits/17185e82380b921cbe54e0831b7adb7ec492f737
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zhuyifei1999/guppy3/compare/refs/tags/v3.1.4.post1...v3.1.5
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
