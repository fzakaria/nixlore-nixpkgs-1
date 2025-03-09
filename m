From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.boltztrap2: 25.2.1 -> 25.3.1
Date: Sun, 09 Mar 2025 13:00:02 +0000
Message-ID: <388429.patch.8b1c27adaec6@nixpkgs.nixlore.dev>
In-Reply-To: <388429@nixpkgs.nixlore.dev>
References: <388429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388429/commits/8b1c27adaec66bc418d2f09f94a9796b41607e14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boltztrap2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boltztrap2/default.nix b/pkgs/development/python-modules/boltztrap2/default.nix
index 012074def420..6ce0e46680ee 100644
--- a/pkgs/development/python-modules/boltztrap2/default.nix
+++ b/pkgs/development/python-modules/boltztrap2/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "boltztrap2";
-  version = "25.2.1";
+  version = "25.3.1";
 
   pyproject = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "boltztrap2";
     inherit version;
-    hash = "sha256-vsg3VsN4sea+NFNwTk/5KiT/vwftDYRSAIflK+rwbQs=";
+    hash = "sha256-JUIGh/6AF+xYLmF3QN47/A5E9zPKdhO2lhn97giZJ48=";
   };
 
   postPatch = ''
