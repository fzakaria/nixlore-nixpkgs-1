From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.yalexs: 8.0.2 -> 8.3.3
Date: Fri, 16 Aug 2024 21:40:46 +0000
Message-ID: <335241.patch.385663b3c693@nixpkgs.nixlore.dev>
In-Reply-To: <335241@nixpkgs.nixlore.dev>
References: <335241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335241/commits/385663b3c6932b18594d1178c223b062a63f9622
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/yalexs/compare/refs/tags/v8.0.2...v8.3.3

Changelog: https://github.com/bdraco/yalexs/releases/tag/v8.3.3
---
 pkgs/development/python-modules/yalexs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yalexs/default.nix b/pkgs/development/python-modules/yalexs/default.nix
index 8ae46e2e40f2..43c169eb98a4 100644
--- a/pkgs/development/python-modules/yalexs/default.nix
+++ b/pkgs/development/python-modules/yalexs/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "yalexs";
-  version = "8.0.2";
+  version = "8.3.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = "yalexs";
     rev = "refs/tags/v${version}";
-    hash = "sha256-1LTDP9j0TcK1vl914bdNR+I2K21vg4D2m5FyiucnKzo=";
+    hash = "sha256-3tTIr5vgIEQdCHZ7k6vPaD8ewnZvKSAufuKdWxps++I=";
   };
 
   postPatch = ''
