From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update pkgs/development/python-modules/anndata/default.nix
Date: Fri, 20 Jun 2025 22:25:57 +0000
Message-ID: <418562.patch.b83a1085d2bf@nixpkgs.nixlore.dev>
In-Reply-To: <418562@nixpkgs.nixlore.dev>
References: <418562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418562/commits/b83a1085d2bf7abf59bedbab461ee8c6c63a0858
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <nix@dotlambda.de>
---
 pkgs/development/python-modules/anndata/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
index 95ff0514d142..4739bc5c7154 100644
--- a/pkgs/development/python-modules/anndata/default.nix
+++ b/pkgs/development/python-modules/anndata/default.nix
@@ -142,7 +142,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "anndata" ];
 
   meta = {
-    description = "Annotated data";
+    description = "Python package for handling annotated data matrices in memory and on disk";
     homepage = "https://anndata.readthedocs.io/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ samuela ];
