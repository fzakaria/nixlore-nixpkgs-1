From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.treelib: 1.7.0 -> 1.7.1
Date: Sun, 09 Mar 2025 14:26:25 +0000
Message-ID: <388441.patch.f2cfd4b62f2b@nixpkgs.nixlore.dev>
In-Reply-To: <388441@nixpkgs.nixlore.dev>
References: <388441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388441/commits/f2cfd4b62f2bcd7e1868409f6f802c60c1042730
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/treelib/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/treelib/default.nix b/pkgs/development/python-modules/treelib/default.nix
index 213823da0e28..1fd566f4c27d 100644
--- a/pkgs/development/python-modules/treelib/default.nix
+++ b/pkgs/development/python-modules/treelib/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "treelib";
-  version = "1.7.0";
+  version = "1.7.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "caesar0301";
     repo = "treelib";
-    rev = "v${version}";
-    hash = "sha256-FIdJWpkOmUVZb+IkYocu1nn+oSPROrkcHeiw9wZupgM=";
+    tag = "v${version}";
+    hash = "sha256-+6Ur2hEhUxHccZLdWHCyCkdI6Zr/wGTBIIzzbpEEiSY=";
   };
 
   propagatedBuildInputs = [ six ];
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Efficient implementation of tree data structure in python 2/3";
     homepage = "https://github.com/caesar0301/treelib";
-    changelog = "https://github.com/caesar0301/treelib/releases/tag/${src.rev}";
+    changelog = "https://github.com/caesar0301/treelib/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [ mbalatsko ];
   };
