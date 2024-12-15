From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.relatorio: 0.10.2 -> 0.11.1
Date: Sun, 15 Dec 2024 07:44:59 +0000
Message-ID: <365309.patch.bdbcc39e8056@nixpkgs.nixlore.dev>
In-Reply-To: <365309@nixpkgs.nixlore.dev>
References: <365309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365309/commits/bdbcc39e80562e850c0e59362d89f6f90ee95880
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/relatorio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/relatorio/default.nix b/pkgs/development/python-modules/relatorio/default.nix
index 1a45c719e061..325644a026e1 100644
--- a/pkgs/development/python-modules/relatorio/default.nix
+++ b/pkgs/development/python-modules/relatorio/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "relatorio";
-  version = "0.10.2";
+  version = "0.11.1";
 
   disabled = pythonOlder "3.5";
 
@@ -20,7 +20,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-zgCOmcR9FWj0lpi78U0G1CKR5kyNyr541HusIrBpF/Q=";
+    hash = "sha256-e6CvclFrRfXR5fL2ZG1LZxTTsTRouLsDicCwvXtySGE=";
   };
 
   propagatedBuildInputs = [
