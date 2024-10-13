From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mkdocs-macros: 1.0.5 -> 1.3.5
Date: Sun, 13 Oct 2024 18:40:50 +0000
Message-ID: <348327.patch.d3f844921d21@nixpkgs.nixlore.dev>
In-Reply-To: <348327@nixpkgs.nixlore.dev>
References: <348327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348327/commits/d3f844921d210d1e566a594735a8d5d0f59859c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs-macros/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-macros/default.nix b/pkgs/development/python-modules/mkdocs-macros/default.nix
index bc73fe8848e1..464457b06d74 100644
--- a/pkgs/development/python-modules/mkdocs-macros/default.nix
+++ b/pkgs/development/python-modules/mkdocs-macros/default.nix
@@ -12,11 +12,11 @@
 
 buildPythonPackage rec {
   pname = "mkdocs-macros-plugin";
-  version = "1.0.5";
+  version = "1.3.5";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-/jSNdfAckR82K22ZjFez2FtQWHbd5p25JPLFEsOVwyg=";
+    hash = "sha256-X9aWnixD4jAx/7cZvr50IRY+om9Nw2CvI0MUTKl5sEs=";
   };
 
   propagatedBuildInputs = [
