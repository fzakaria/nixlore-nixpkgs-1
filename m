From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update pkgs/development/python-modules/anndata/default.nix
Date: Fri, 20 Jun 2025 22:25:56 +0000
Message-ID: <418562.patch.f82aae7c2547@nixpkgs.nixlore.dev>
In-Reply-To: <418562@nixpkgs.nixlore.dev>
References: <418562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418562/commits/f82aae7c2547e06711a684d05d76dc7b9e0f5114
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <nix@dotlambda.de>
---
 pkgs/development/python-modules/anndata/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
index 62e44c6ad64b..95ff0514d142 100644
--- a/pkgs/development/python-modules/anndata/default.nix
+++ b/pkgs/development/python-modules/anndata/default.nix
@@ -55,7 +55,7 @@ buildPythonPackage rec {
     scipy
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     awkward
     boltons
     dask
