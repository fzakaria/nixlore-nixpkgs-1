From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pysuezv2: 1.3.2 -> 1.3.5
Date: Fri, 13 Dec 2024 12:20:48 +0000
Message-ID: <364893.patch.c58ca3970600@nixpkgs.nixlore.dev>
In-Reply-To: <364893@nixpkgs.nixlore.dev>
References: <364893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364893/commits/c58ca39706005fc59a962eb8cf5404ec1b2b8eee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jb101010-2/pySuez/compare/refs/tags/1.3.2...1.3.5

Changelog: https://github.com/jb101010-2/pySuez/releases/tag/1.3.5
---
 pkgs/development/python-modules/pysuezv2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysuezv2/default.nix b/pkgs/development/python-modules/pysuezv2/default.nix
index 7232ad38ba09..b0eac1447d32 100644
--- a/pkgs/development/python-modules/pysuezv2/default.nix
+++ b/pkgs/development/python-modules/pysuezv2/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pysuezv2";
-  version = "1.3.2";
+  version = "1.3.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "jb101010-2";
     repo = "pySuez";
     rev = "refs/tags/${version}";
-    hash = "sha256-aThZN5Ece9zzEICjLj2HmYoLwDhd7rft3Il3kM73h7M=";
+    hash = "sha256-BG5nX2S+WV0Bdwm/cvm+mGO1RUd+F312tZ4jws6A/d8=";
   };
 
   build-system = [ hatchling ];
