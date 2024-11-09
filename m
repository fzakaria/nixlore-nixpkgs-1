From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.keep: update meta
Date: Sat, 09 Nov 2024 07:37:12 +0000
Message-ID: <354697.patch.0733bbf17e81@nixpkgs.nixlore.dev>
In-Reply-To: <354697@nixpkgs.nixlore.dev>
References: <354697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354697/commits/0733bbf17e815c0daaa7ac8deb1a19329cfef311
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keep/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/keep/default.nix b/pkgs/development/python-modules/keep/default.nix
index d14cc04f7317..453a527dd50a 100644
--- a/pkgs/development/python-modules/keep/default.nix
+++ b/pkgs/development/python-modules/keep/default.nix
@@ -32,12 +32,12 @@ buildPythonPackage rec {
   doCheck = false;
   pythonImportsCheck = [ "keep" ];
 
-  meta = with lib; {
-    homepage = "https://github.com/orkohunter/keep";
-    description = "Meta CLI toolkit: Personal shell command keeper and snippets manager";
+  meta = {
+    description = "Meta CLI toolkit to keep personal shell command keeper and manage snippets";
+    homepage = "https://github.com/OrkoHunter/keep";
+    changelog = "https://github.com/OrkoHunter/keep/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ris ];
     mainProgram = "keep";
-    platforms = platforms.all;
-    license = licenses.mit;
-    maintainers = with maintainers; [ ris ];
   };
 }
