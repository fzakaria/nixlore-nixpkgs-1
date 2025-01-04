From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.guppy3: 3.1.4.post1 -> 3.1.5
Date: Sat, 04 Jan 2025 21:44:15 +0000
Message-ID: <370983.patch.243e9b77ee10@nixpkgs.nixlore.dev>
In-Reply-To: <370983@nixpkgs.nixlore.dev>
References: <370983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370983/commits/243e9b77ee1053edfd7bee7abca923e8c80f8942
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
