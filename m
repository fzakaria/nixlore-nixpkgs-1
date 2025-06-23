From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.paddlex: 3.0.1 -> 3.0.3
Date: Mon, 23 Jun 2025 20:12:16 +0000
Message-ID: <419366.patch.ee6cfad313d6@nixpkgs.nixlore.dev>
In-Reply-To: <419366@nixpkgs.nixlore.dev>
References: <419366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419366/commits/ee6cfad313d6beb553a9c42d37f38b21fc7ebed5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PaddlePaddle/PaddleX/compare/refs/tags/v3.0.1...refs/tags/v3.0.3

Changelog: https://github.com/PaddlePaddle/PaddleX/releases/tag/v3.0.3
---
 pkgs/development/python-modules/paddlex/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paddlex/default.nix b/pkgs/development/python-modules/paddlex/default.nix
index a60c3e1d8534..ea4bb32e213c 100644
--- a/pkgs/development/python-modules/paddlex/default.nix
+++ b/pkgs/development/python-modules/paddlex/default.nix
@@ -18,6 +18,7 @@
   typing-extensions,
   ujson,
   distutils,
+  huggingface-hub,
 }:
 
 let
@@ -49,14 +50,14 @@ let
 in
 buildPythonPackage rec {
   pname = "paddlex";
-  version = "3.0.1";
+  version = "3.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PaddlePaddle";
     repo = "PaddleX";
     tag = "v${version}";
-    hash = "sha256-qov5nqGIsSfaho2dcWVsyWKQlJsIJgdX3rDz66JtLDI=";
+    hash = "sha256-uIpt2I6Lx/nJDh4sZYBI6dL8IveQf6aOxA/9vKFU2nU=";
   };
 
   build-system = [ setuptools ];
@@ -82,6 +83,7 @@ buildPythonPackage rec {
     typing-extensions
     ujson
     gputil
+    huggingface-hub
   ];
 
   meta = {
