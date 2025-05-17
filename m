From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python3Packages.tableauserverclient: 0.37 -> 0.38
Date: Sat, 17 May 2025 13:32:24 +0000
Message-ID: <407958.patch.14b707bd259c@nixpkgs.nixlore.dev>
In-Reply-To: <407958@nixpkgs.nixlore.dev>
References: <407958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407958/commits/14b707bd259c6b86263ed961c859f7cf7da7dd7a
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tableauserverclient/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tableauserverclient/default.nix b/pkgs/development/python-modules/tableauserverclient/default.nix
index b78488793a7f..0a34dd6e7dbd 100644
--- a/pkgs/development/python-modules/tableauserverclient/default.nix
+++ b/pkgs/development/python-modules/tableauserverclient/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "tableauserverclient";
-  version = "0.37";
+  version = "0.38";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-3jQtEuKABN0P2AmQ7NEKsabbokd73RIjFvbBpa52pfg=";
+    hash = "sha256-Td2QW10vsKojhk9eeO90QbArdIuNn+hbNk9LvCYwgyo=";
   };
 
   pythonRelaxDeps = [
