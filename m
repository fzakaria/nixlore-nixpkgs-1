From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.typing-validation: 1.2.11 -> 1.2.12
Date: Thu, 20 Mar 2025 11:50:54 +0000
Message-ID: <391547.patch.ba294c29ac76@nixpkgs.nixlore.dev>
In-Reply-To: <391547@nixpkgs.nixlore.dev>
References: <391547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391547/commits/ba294c29ac762b5baf190b7c8921910b606a4b69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typing-validation/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/typing-validation/default.nix b/pkgs/development/python-modules/typing-validation/default.nix
index 172a23f459ba..2feb759bd877 100644
--- a/pkgs/development/python-modules/typing-validation/default.nix
+++ b/pkgs/development/python-modules/typing-validation/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "typing-validation";
-  version = "1.2.11";
+  version = "1.2.12";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "hashberg-io";
     repo = "typing-validation";
     tag = "v${version}";
-    hash = "sha256-0scXoAPkx/VBIbNRMtFoRRbmGpC2RzNRmQG4mRXSxrs=";
+    hash = "sha256-N0VAxlxB96NA01c/y4xtoLKoiqAxfhJJV0y/3w6H9ek=";
   };
 
   build-system = [
@@ -48,7 +48,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Simple library for runtime type-checking";
     homepage = "https://github.com/hashberg-io/typing-validation";
-    changelog = "https://github.com/hashberg-io/typing-validation/releases/tag/v${version}";
+    changelog = "https://github.com/hashberg-io/typing-validation/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ vizid ];
   };
