From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python312Packages.symengine: 0.14.0 -> 0.14.1
Date: Wed, 19 Mar 2025 18:13:06 +0000
Message-ID: <391343.patch.77b0656b486a@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/77b0656b486a77d06e46634fd427e226ae820c8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/symengine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/symengine/default.nix b/pkgs/development/python-modules/symengine/default.nix
index 2600346d71f3..9b5a0b4fd9ec 100644
--- a/pkgs/development/python-modules/symengine/default.nix
+++ b/pkgs/development/python-modules/symengine/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "symengine";
-  version = "0.14.0";
+  version = "0.14.1";
 
   build-system = [ setuptools ];
   pyproject = true;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "symengine";
     repo = "symengine.py";
     tag = "v${version}";
-    hash = "sha256-jzEQLfiV/TLLUm9DKPCRKjpxfj3kYtobOcGifsdwaxY=";
+    hash = "sha256-adzODm7gAqwAf7qzfRQ1AG8mC3auiXM4OsV/0h+ZmUg=";
   };
 
   env = {
