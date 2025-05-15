From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paramax: 0.0.0 -> 0.0.3
Date: Thu, 15 May 2025 05:41:23 +0000
Message-ID: <407253.patch.37f27af14a87@nixpkgs.nixlore.dev>
In-Reply-To: <407253@nixpkgs.nixlore.dev>
References: <407253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407253/commits/37f27af14a874dd2dfa5cb0b184f023b241e6bab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paramax/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/paramax/default.nix b/pkgs/development/python-modules/paramax/default.nix
index 70a91c6e61ec..c224505027b8 100644
--- a/pkgs/development/python-modules/paramax/default.nix
+++ b/pkgs/development/python-modules/paramax/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "paramax";
-  version = "0.0.0";
+  version = "0.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "danielward27";
     repo = "paramax";
     tag = "v${version}";
-    hash = "sha256-w6F9XuQEwRfOei6gDAyCHt2HUY7I4H92AlEv1Xddv54=";
+    hash = "sha256-aPbYG3UGR8YbRa2GLLrZvYPxRK5LRGMF8HBTpaZmKds=";
   };
 
   build-system = [
@@ -46,7 +46,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    description = "A small library of paramaterizations and parameter constraints for PyTrees";
+    description = "Small library of paramaterizations and parameter constraints for PyTrees";
     homepage = "https://github.com/danielward27/paramax";
     changelog = "https://github.com/danielward27/paramax/releases/tag/v${version}";
     license = lib.licenses.mit;
