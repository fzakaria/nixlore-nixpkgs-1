From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.kmapper: add missing test dependency
Date: Sun, 22 Jun 2025 22:44:20 +0000
Message-ID: <419111.patch.c2c115b35820@nixpkgs.nixlore.dev>
In-Reply-To: <419111@nixpkgs.nixlore.dev>
References: <419111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419111/commits/c2c115b35820566b87cabb15ab4cbbbb06a04848
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kmapper/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/kmapper/default.nix b/pkgs/development/python-modules/kmapper/default.nix
index f71c6c60a69f..895e94b1db51 100644
--- a/pkgs/development/python-modules/kmapper/default.nix
+++ b/pkgs/development/python-modules/kmapper/default.nix
@@ -13,6 +13,7 @@
   scipy,
 
   # tests
+  anywidget,
   igraph,
   ipywidgets,
   matplotlib,
@@ -45,6 +46,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "kmapper" ];
 
   nativeCheckInputs = [
+    anywidget
     igraph
     ipywidgets
     matplotlib
