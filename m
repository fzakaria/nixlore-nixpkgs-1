From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ephem: 4.1.6 -> 4.2
Date: Mon, 24 Feb 2025 04:03:46 +0000
Message-ID: <384674.patch.baa84e5a272e@nixpkgs.nixlore.dev>
In-Reply-To: <384674@nixpkgs.nixlore.dev>
References: <384674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384674/commits/baa84e5a272ea3c7644ad05fb523d46882e377b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ephem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ephem/default.nix b/pkgs/development/python-modules/ephem/default.nix
index c3c0a9c0bc1b..384ab3ce6597 100644
--- a/pkgs/development/python-modules/ephem/default.nix
+++ b/pkgs/development/python-modules/ephem/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "ephem";
-  version = "4.1.6";
+  version = "4.2";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-DtLk6nb52z7t4iBK2rivPxcIIBx8BO6FEecQpUymQl8=";
+    hash = "sha256-PE/WT0U+j0DPhiQgpw2pWnG2SHrOdejgz4XXNwfbYGU=";
   };
 
   nativeCheckInputs = [
