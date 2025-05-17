From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python313Packages.lz4: 4.4.3 -> 4.4.4
Date: Sat, 17 May 2025 22:57:09 +0000
Message-ID: <408185.patch.613f98541f45@nixpkgs.nixlore.dev>
In-Reply-To: <408185@nixpkgs.nixlore.dev>
References: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185/commits/613f98541f45470910998331e6d915d7a640b686
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python-lz4/python-lz4/releases/tag/v4.4.4
---
 pkgs/development/python-modules/lz4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lz4/default.nix b/pkgs/development/python-modules/lz4/default.nix
index 048cc8e163f7..a1f123b8ea2d 100644
--- a/pkgs/development/python-modules/lz4/default.nix
+++ b/pkgs/development/python-modules/lz4/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "lz4";
-  version = "4.4.3";
+  version = "4.4.4";
   pyproject = true;
 
   disabled = pythonOlder "3.5";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "python-lz4";
     repo = "python-lz4";
     tag = "v${version}";
-    hash = "sha256-Jnmi2eyTGbPuqw0llQ5xpUWlj+8QvRHMwkak/GsypU0=";
+    hash = "sha256-RoM2U47T5WLepJlbJhJAeqKRP8Zf3twndqmMSViI5Z8=";
   };
 
   postPatch = ''
