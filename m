From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python312Packages.pydantic-yaml-0: 0.11.2 -> 1.3.0
Date: Sun, 02 Jun 2024 00:25:19 +0000
Message-ID: <316542.patch.df2ca8a0e3f7@nixpkgs.nixlore.dev>
In-Reply-To: <316542@nixpkgs.nixlore.dev>
References: <316542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316542/commits/df2ca8a0e3f7a42de48811232a3b0917ed3448bb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NowanIlfideme/pydantic-yaml/releases/tag/v1.3.0
---
 pkgs/development/python-modules/pydantic-yaml-0/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-yaml-0/default.nix b/pkgs/development/python-modules/pydantic-yaml-0/default.nix
index 411b56e8ee3c..41c568b0340a 100644
--- a/pkgs/development/python-modules/pydantic-yaml-0/default.nix
+++ b/pkgs/development/python-modules/pydantic-yaml-0/default.nix
@@ -17,7 +17,7 @@
 buildPythonPackage rec {
   pname = "pydantic_yaml-0";
   # nixpkgs-update: no auto update
-  version = "0.11.2";
+  version = "1.3.0";
 
   pyproject = true;
 
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "NowanIlfideme";
     repo = "pydantic-yaml";
     rev = "refs/tags/v${version}";
-    hash = "sha256-AeUyVav0/k4Fz69Qizn4hcJKoi/CDR9eUan/nJhWsDY=";
+    hash = "sha256-Kv1nLR91iwShmCgduXA07+a+2EP1nnvaC7fBAn/ufEM=";
   };
 
   postPatch = ''
