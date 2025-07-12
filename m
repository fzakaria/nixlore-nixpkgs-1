From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymodes: 2.20 -> 2.21.1
Date: Sat, 12 Jul 2025 21:04:14 +0000
Message-ID: <424678.patch.533ee2fb2dbb@nixpkgs.nixlore.dev>
In-Reply-To: <424678@nixpkgs.nixlore.dev>
References: <424678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424678/commits/533ee2fb2dbba1bd27d1ee91520d195686d63eda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymodes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymodes/default.nix b/pkgs/development/python-modules/pymodes/default.nix
index ce88dc8ba6cf..b37863e351ff 100644
--- a/pkgs/development/python-modules/pymodes/default.nix
+++ b/pkgs/development/python-modules/pymodes/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "pymodes";
-  version = "2.20";
+  version = "2.21.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "junzis";
     repo = "pyModeS";
     tag = "v${version}";
-    hash = "sha256-BC1GLQW0/UBVwx3346mZsXSREGeVS+GhqH2Rl2faUoY=";
+    hash = "sha256-Tla5hJ7J/3R4r4fTQMUIpY+QGvLRuNMZfWU0RsAiuk0=";
   };
 
   build-system = [
