From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mongomock: 4.2.0.post1 -> 4.3.0
Date: Wed, 20 Nov 2024 15:27:24 +0000
Message-ID: <357582.patch.3a3e7904b745@nixpkgs.nixlore.dev>
In-Reply-To: <357582@nixpkgs.nixlore.dev>
References: <357582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357582/commits/3a3e7904b74518fa7f0e8edacdd00e7e505fde1d
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/mongomock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mongomock/default.nix b/pkgs/development/python-modules/mongomock/default.nix
index 608422286622..1dbe742f0471 100644
--- a/pkgs/development/python-modules/mongomock/default.nix
+++ b/pkgs/development/python-modules/mongomock/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "mongomock";
-  version = "4.2.0.post1";
+  version = "4.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-kkHSzscnS5c22+jtrLGVKP9mrzs3ebMk157MQgEifzE=";
+    hash = "sha256-MmZ7eQZvq8EtTxfxao/XNhtfRDUgizujLCJuUiEqjDA=";
   };
 
   build-system = [
