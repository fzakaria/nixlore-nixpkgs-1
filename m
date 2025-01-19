From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.textual-dev: 1.5.1 -> 1.7.0
Date: Sun, 19 Jan 2025 20:25:03 +0000
Message-ID: <375144.patch.cd622d823877@nixpkgs.nixlore.dev>
In-Reply-To: <375144@nixpkgs.nixlore.dev>
References: <375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375144/commits/cd622d823877963d232cac535d513ca4ccf54f24
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Textualize/textual-dev/releases/tag/v1.7.0
---
 pkgs/development/python-modules/textual-dev/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/textual-dev/default.nix b/pkgs/development/python-modules/textual-dev/default.nix
index 694612a3dee6..d1a78f756c99 100644
--- a/pkgs/development/python-modules/textual-dev/default.nix
+++ b/pkgs/development/python-modules/textual-dev/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "textual-dev";
-  version = "1.5.1";
+  version = "1.7.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "Textualize";
     repo = "textual-dev";
     tag = "v${version}";
-    hash = "sha256-QnMKVt1WxnwGnZFNb7Gbus7xewGvyG5xJ0hIKKK5hug=";
+    hash = "sha256-f/tceRELDLONzOVVpbbqa5eiXJ1QzYw3A47R/9EqEU4=";
   };
 
   build-system = [ poetry-core ];
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Development tools for Textual";
     homepage = "https://github.com/Textualize/textual-dev";
-    changelog = "https://github.com/Textualize/textual-dev/releases/tag/v${version}";
+    changelog = "https://github.com/Textualize/textual-dev/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ yannip ];
     mainProgram = "textual";
