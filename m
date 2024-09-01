From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/49] python312Packages.aioruckus: 0.40 -> 0.41
Date: Sun, 01 Sep 2024 02:37:17 +0000
Message-ID: <338722.patch.0e97b96cfad7@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722/commits/0e97b96cfad740b17863609eed61743cc1a8c741
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ms264556/aioruckus/compare/refs/tags/v0.40...0.41
---
 pkgs/development/python-modules/aioruckus/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/aioruckus/default.nix b/pkgs/development/python-modules/aioruckus/default.nix
index 95dbb3188d45..e38c13e78269 100644
--- a/pkgs/development/python-modules/aioruckus/default.nix
+++ b/pkgs/development/python-modules/aioruckus/default.nix
@@ -26,11 +26,6 @@ buildPythonPackage rec {
     hash = "sha256-acu0EWP/k0qyylPtM8IBxhJhhQhXpbG2NheYpD8RTG8=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=68.1" "setuptools"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
