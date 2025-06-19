From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Thu, 19 Jun 2025 18:43:05 +0000
Message-ID: <418230.patch.02cd2e32168d@nixpkgs.nixlore.dev>
In-Reply-To: <418230@nixpkgs.nixlore.dev>
References: <418230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418230/commits/02cd2e32168d085aa630a08b71137956c2eb0d20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lsprotocol/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lsprotocol/default.nix b/pkgs/development/python-modules/lsprotocol/default.nix
index 06e85fae1e73..67ae5e01d68d 100644
--- a/pkgs/development/python-modules/lsprotocol/default.nix
+++ b/pkgs/development/python-modules/lsprotocol/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "lsprotocol";
-  version = "2023.0.1";
+  version = "2025.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "microsoft";
     repo = "lsprotocol";
     tag = version;
-    hash = "sha256-PHjLKazMaT6W4Lve1xNxm6hEwqE3Lr2m5L7Q03fqb68=";
+    hash = "sha256-DrWXHMgDZSQQ6vsmorThMrUTX3UQU+DajSEOdxoXrFQ=";
   };
 
   nativeBuildInputs = [
@@ -67,7 +67,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python implementation of the Language Server Protocol";
     homepage = "https://github.com/microsoft/lsprotocol";
-    changelog = "https://github.com/microsoft/lsprotocol/releases/tag/${version}";
+    changelog = "https://github.com/microsoft/lsprotocol/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [
       doronbehar
