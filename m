From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.color-operations: 0.1.4 -> 0.1.6
Date: Fri, 04 Oct 2024 20:02:32 +0000
Message-ID: <346505.patch.dd11ed78c3f3@nixpkgs.nixlore.dev>
In-Reply-To: <346505@nixpkgs.nixlore.dev>
References: <346505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346505/commits/dd11ed78c3f3d872324376aa0d95a08c37f849f9
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/color-operations/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/color-operations/default.nix b/pkgs/development/python-modules/color-operations/default.nix
index faca0ad788eb..c664281eba04 100644
--- a/pkgs/development/python-modules/color-operations/default.nix
+++ b/pkgs/development/python-modules/color-operations/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "color-operations";
-  version = "0.1.4";
+  version = "0.1.6";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "vincentsarago";
     repo = "color-operations";
     tag = version;
-    hash = "sha256-qqOTmVYD3VfjeVJtYvDQw+cxjcTsmqTYQNL1qMX+fL4=";
+    hash = "sha256-hHfcScKYemvPg2V5wn1Wsctjg6vgzljk5sAw+I+kS6w=";
   };
 
   build-system = [
