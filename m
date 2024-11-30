From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.moderngl-window: 3.0.0 -> 3.0.1
Date: Sat, 30 Nov 2024 19:23:11 +0000
Message-ID: <360534.patch.e1481f5f7fe3@nixpkgs.nixlore.dev>
In-Reply-To: <360534@nixpkgs.nixlore.dev>
References: <360534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360534/commits/e1481f5f7fe327717e91e63556ac644b5391334b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/moderngl/moderngl_window/compare/refs/tags/3.0.0...3.0.2

Changelog:
https://github.com/moderngl/moderngl-window/blob/3.0.2/CHANGELOG.md
---
 pkgs/development/python-modules/moderngl-window/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/moderngl-window/default.nix b/pkgs/development/python-modules/moderngl-window/default.nix
index 98f091927bdb..0f24382261fe 100644
--- a/pkgs/development/python-modules/moderngl-window/default.nix
+++ b/pkgs/development/python-modules/moderngl-window/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "moderngl-window";
-  version = "3.0.0";
+  version = "3.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moderngl";
     repo = "moderngl_window";
     rev = "refs/tags/${version}";
-    hash = "sha256-V6QQCQcSSEt11+Xv6HtWZSH+/nPFRZZK1ThQJipIT0M=";
+    hash = "sha256-J7vcEuJC0fVYyalSm9jDT44mLThoMw78Xmj5Ap3Q9ME=";
   };
 
   pythonRelaxDeps = [ "pillow" ];
