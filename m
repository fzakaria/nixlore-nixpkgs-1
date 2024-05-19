From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.phe: 1.5.0 -> 1.5.1
Date: Sun, 19 May 2024 14:09:46 +0000
Message-ID: <312903.patch.8597b3328bd1@nixpkgs.nixlore.dev>
In-Reply-To: <312903@nixpkgs.nixlore.dev>
References: <312903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312903/commits/8597b3328bd1bc3e0bbbe821b66947dc4fa26f7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/phe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/phe/default.nix b/pkgs/development/python-modules/phe/default.nix
index 98f6a02f2f19..0cf03e077cdc 100644
--- a/pkgs/development/python-modules/phe/default.nix
+++ b/pkgs/development/python-modules/phe/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "phe";
-  version = "1.5.0";
+  version = "1.5.1";
   pyproject = true;
 
   # https://github.com/data61/python-paillier/issues/51
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "data61";
     repo = "python-paillier";
     rev = "refs/tags/${version}";
-    hash = "sha256-fsZ8x/K+8V4zyVgkci6XNAm89zQFWEbmRVp4jazFfVY=";
+    hash = "sha256-P//4ZL4+2zcB5sWvujs2N0CHFz+EBLERWrPGLLHj6CY=";
   };
 
   build-system = [ setuptools ];
