From: "Tommimon" <37435103+Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Fixed homepage and dependencies list
Date: Sun, 01 Jun 2025 09:01:38 +0000
Message-ID: <412879.patch.1de328facdb2@nixpkgs.nixlore.dev>
In-Reply-To: <412879@nixpkgs.nixlore.dev>
References: <412879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412879/commits/1de328facdb2ff65971fe86da1d2f1baac54a7aa
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/modularcalculator/default.nix           | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/modularcalculator/default.nix b/pkgs/development/python-modules/modularcalculator/default.nix
index 0a4708f5f775..64c34789ee26 100644
--- a/pkgs/development/python-modules/modularcalculator/default.nix
+++ b/pkgs/development/python-modules/modularcalculator/default.nix
@@ -26,16 +26,15 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     pyyaml
     scipy
+    strct
   ];
 
-  dependencies = [ strct ];
-
   meta = {
     description = "Powerful modular calculator engine";
-    homepage = "https://github.com/JordanL2/ModularCalculatorInterface";
+    homepage = "https://github.com/JordanL2/ModularCalculator";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ Tommimon ];
   };
