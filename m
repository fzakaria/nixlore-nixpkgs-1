From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rmscene: 0.6.1 -> 0.7.0
Date: Wed, 26 Mar 2025 22:04:11 +0000
Message-ID: <393528.patch.a74cbc81b73c@nixpkgs.nixlore.dev>
In-Reply-To: <393528@nixpkgs.nixlore.dev>
References: <393528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393528/commits/a74cbc81b73c58a03c12b29fdd5f8367a0b397e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rmscene/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rmscene/default.nix b/pkgs/development/python-modules/rmscene/default.nix
index 10a6a6293a20..8187e5f6a41c 100644
--- a/pkgs/development/python-modules/rmscene/default.nix
+++ b/pkgs/development/python-modules/rmscene/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "rmscene";
-  version = "0.6.1";
+  version = "0.7.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "ricklupton";
     repo = "rmscene";
     tag = "v${version}";
-    hash = "sha256-mgEjGfoQW73DcwMEXflR3/Ole4c5uXZJVJ699KNSqKg=";
+    hash = "sha256-LaUzWEptzCGir6ZOgyMfP3Uf+jERT+cTb7Wx/eean1I=";
   };
 
   build-system = [
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/ricklupton/rmscene/blob/${src.rev}/README.md#changelog";
+    changelog = "https://github.com/ricklupton/rmscene/blob/${src.tag}/README.md#changelog";
     description = "Read v6 .rm files from the reMarkable tablet";
     homepage = "https://github.com/ricklupton/rmscene";
     license = lib.licenses.mit;
