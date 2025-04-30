From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dogpile-cache: 1.3.4 -> 1.4.0
Date: Wed, 30 Apr 2025 20:17:59 +0000
Message-ID: <403147.patch.6ed0c0ff7df8@nixpkgs.nixlore.dev>
In-Reply-To: <403147@nixpkgs.nixlore.dev>
References: <403147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403147/commits/6ed0c0ff7df8b0e23c8ed74c1b053b4414c40c02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dogpile-cache/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dogpile-cache/default.nix b/pkgs/development/python-modules/dogpile-cache/default.nix
index 658c4cfda6d2..da5f7b723137 100644
--- a/pkgs/development/python-modules/dogpile-cache/default.nix
+++ b/pkgs/development/python-modules/dogpile-cache/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "dogpile-cache";
-  version = "1.3.4";
+  version = "1.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "dogpile_cache";
     inherit version;
-    hash = "sha256-TwKVV19f3T9+E8hLqONmVpcdGGmiCBtHN+yZ7eN4qMA=";
+    hash = "sha256-sAqeL0Cc+b9Iwuej4+aNrF+nWROsvxpi+CfIEtNfPQk=";
   };
 
   build-system = [ setuptools ];
