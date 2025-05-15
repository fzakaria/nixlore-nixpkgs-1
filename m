From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.consolekit: 1.7.2 -> 1.9.0
Date: Thu, 15 May 2025 11:58:22 +0000
Message-ID: <407335.patch.fc9f9c2f4d20@nixpkgs.nixlore.dev>
In-Reply-To: <407335@nixpkgs.nixlore.dev>
References: <407335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407335/commits/fc9f9c2f4d20372ef29f91f39c3cd7661581e6e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/consolekit/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/consolekit/default.nix b/pkgs/development/python-modules/consolekit/default.nix
index 2d747f8919be..bc2fb0d14572 100644
--- a/pkgs/development/python-modules/consolekit/default.nix
+++ b/pkgs/development/python-modules/consolekit/default.nix
@@ -12,12 +12,12 @@
 }:
 buildPythonPackage rec {
   pname = "consolekit";
-  version = "1.7.2";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-3qa58lA2nquII99W+SGEQHHlb1BRrAWdihUOiQYmcns=";
+    hash = "sha256-gePFFOq6jQF0QA0gls1+cjdNMRutZfM2Og6/FpP0w3Q=";
   };
 
   build-system = [ flit-core ];
@@ -32,8 +32,8 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    description = "Additional utilities for click.";
-    homepage = "https://pypi.org/project/consolekit";
+    description = "Additional utilities for click";
+    homepage = "https://github.com/domdfcoding/consolekit";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tyberius-prime ];
   };
