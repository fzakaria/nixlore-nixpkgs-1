From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/34] python312Packages.latex2pydata: 0.2.0 -> 0.3.0
Date: Tue, 04 Jun 2024 14:12:36 +0000
Message-ID: <317202.patch.6ef9d5288a6a@nixpkgs.nixlore.dev>
In-Reply-To: <317202@nixpkgs.nixlore.dev>
References: <317202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317202/commits/6ef9d5288a6aef9370fc2f9f61970ba03301614d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/latex2pydata/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/latex2pydata/default.nix b/pkgs/development/python-modules/latex2pydata/default.nix
index f6b9654aaad5..535978bad8aa 100644
--- a/pkgs/development/python-modules/latex2pydata/default.nix
+++ b/pkgs/development/python-modules/latex2pydata/default.nix
@@ -7,16 +7,15 @@
 
 buildPythonPackage rec {
   pname = "latex2pydata";
-  version = "0.2.0";
-
-  format = "pyproject";
+  version = "0.3.0";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-lFYGBFox7fv/vlfqZN3xsh9UIRCQ+C5Cizq9j4RTcJ0=";
+    hash = "sha256-XMGmTK1H6f66pI/wDLA3+Pytl4A7spbMMpfa77xr2M4=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
