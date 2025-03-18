From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.wolf-comm: 0.0.21 -> 0.0.23
Date: Tue, 18 Mar 2025 19:58:08 +0000
Message-ID: <391062.patch.6226fe3b49f6@nixpkgs.nixlore.dev>
In-Reply-To: <391062@nixpkgs.nixlore.dev>
References: <391062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391062/commits/6226fe3b49f607259b639233dea2d8d207fd0731
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/janrothkegel/wolf-comm/compare/refs/tags/0.0.21...0.0.23

Changelog: https://github.com/janrothkegel/wolf-comm/releases/tag/0.0.23
---
 pkgs/development/python-modules/wolf-comm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wolf-comm/default.nix b/pkgs/development/python-modules/wolf-comm/default.nix
index 32bc2005f636..f7171efca681 100644
--- a/pkgs/development/python-modules/wolf-comm/default.nix
+++ b/pkgs/development/python-modules/wolf-comm/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "wolf-comm";
-  version = "0.0.21";
+  version = "0.0.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "janrothkegel";
     repo = "wolf-comm";
     tag = version;
-    hash = "sha256-IZJxtMWZNGzzcGpXAzHEOrc2DngZop4yKmfnuXp9urc=";
+    hash = "sha256-LpehooW3vmohiyMwOQTFNLiNCsaLKelWQxQk8bl+y1k=";
   };
 
   build-system = [ setuptools ];
