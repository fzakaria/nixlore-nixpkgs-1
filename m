From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymodes: 2.19 -> 2.20
Date: Fri, 21 Mar 2025 02:02:19 +0000
Message-ID: <391716.patch.0c2b974357e1@nixpkgs.nixlore.dev>
In-Reply-To: <391716@nixpkgs.nixlore.dev>
References: <391716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391716/commits/0c2b974357e14a66558e5b9138ed831638cccb88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymodes/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pymodes/default.nix b/pkgs/development/python-modules/pymodes/default.nix
index 6576479e12eb..ce88dc8ba6cf 100644
--- a/pkgs/development/python-modules/pymodes/default.nix
+++ b/pkgs/development/python-modules/pymodes/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "pymodes";
-  version = "2.19";
+  version = "2.20";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "junzis";
     repo = "pyModeS";
     tag = "v${version}";
-    hash = "sha256-rVxqtT/sBFQM2Y+GPR2Tc5J2skavvjxwPB7paDBqYRQ=";
+    hash = "sha256-BC1GLQW0/UBVwx3346mZsXSREGeVS+GhqH2Rl2faUoY=";
   };
 
   build-system = [
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python Mode-S and ADS-B Decoder";
     homepage = "https://github.com/junzis/pyModeS";
-    changelog = "https://github.com/junzis/pyModeS/releases/tag/v${version}";
+    changelog = "https://github.com/junzis/pyModeS/releases/tag/${src.tag}";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ snicket2100 ];
   };
