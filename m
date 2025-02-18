From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pygreat: pythonRemoveDeps backports.functools_lru_cache fix
Date: Tue, 18 Feb 2025 14:47:17 +0000
Message-ID: <383124.patch.c78199c53a76@nixpkgs.nixlore.dev>
In-Reply-To: <383124@nixpkgs.nixlore.dev>
References: <383124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383124/commits/c78199c53a7606bf247a4961550fd622c84be3f5
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygreat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pygreat/default.nix b/pkgs/development/python-modules/pygreat/default.nix
index 7497a733322f..937ce4b14eaf 100644
--- a/pkgs/development/python-modules/pygreat/default.nix
+++ b/pkgs/development/python-modules/pygreat/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   ];
 
   pythonRemoveDeps = [
-    "backports.functools-lru-cache"
+    "backports.functools_lru_cache"
   ];
 
   dependencies = [
