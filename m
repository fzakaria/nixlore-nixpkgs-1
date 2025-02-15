From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python312Packages.jupytext: 1.16.6 -> 1.16.7
Date: Sat, 15 Feb 2025 01:09:10 +0000
Message-ID: <382180.patch.afe035375869@nixpkgs.nixlore.dev>
In-Reply-To: <382180@nixpkgs.nixlore.dev>
References: <382180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382180/commits/afe035375869932d30a1fb11eb29db5a455ccd3b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mwouts/jupytext/compare/refs/tags/v1.16.6...v1.16.7

Changelog: https://github.com/mwouts/jupytext/blob/v1.16.7/CHANGELOG.md
---
 pkgs/development/python-modules/jupytext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
index 1eb103445ff3..bb37ea889f4f 100644
--- a/pkgs/development/python-modules/jupytext/default.nix
+++ b/pkgs/development/python-modules/jupytext/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "jupytext";
-  version = "1.16.6";
+  version = "1.16.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mwouts";
     repo = "jupytext";
     tag = "v${version}";
-    hash = "sha256-MkFTIHXpe0rYBJsaXwFqDEao+wSL2tG4JtPx1CjHGoY=";
+    hash = "sha256-XGuXR58Coroeff+KGtCzyctuuGwtd6FVjfefs3oGywM=";
   };
 
   build-system = [
