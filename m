From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pygraphviz: 1.13 -> 1.14
Date: Thu, 03 Oct 2024 19:59:06 +0000
Message-ID: <346231.patch.2ec2a19109b9@nixpkgs.nixlore.dev>
In-Reply-To: <346231@nixpkgs.nixlore.dev>
References: <346231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346231/commits/2ec2a19109b9fcae48e6371108bf65497c15b9f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygraphviz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygraphviz/default.nix b/pkgs/development/python-modules/pygraphviz/default.nix
index 201902949cf2..028f69488777 100644
--- a/pkgs/development/python-modules/pygraphviz/default.nix
+++ b/pkgs/development/python-modules/pygraphviz/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "pygraphviz";
-  version = "1.13";
+  version = "1.14";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "pygraphviz";
     repo = "pygraphviz";
     rev = "refs/tags/pygraphviz-${version}";
-    hash = "sha256-/H7eHgs3jtbgat8//1Y1S3iV5s0UBKW+J+zK+f8qGqI=";
+    hash = "sha256-RyUmT2djj2GnVG82xO9HULMAJZb2LYMUGDRvCwaYBg8=";
   };
 
   patches = [
