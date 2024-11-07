From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.explorerscript: unpin igraph
Date: Thu, 07 Nov 2024 05:54:03 +0000
Message-ID: <354144.patch.3605e392d953@nixpkgs.nixlore.dev>
In-Reply-To: <354144@nixpkgs.nixlore.dev>
References: <354144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354144/commits/3605e392d9533e5b691d66faa8e655ff7351dcce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/explorerscript/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/explorerscript/default.nix b/pkgs/development/python-modules/explorerscript/default.nix
index 6f1b346274a2..0eae37829d88 100644
--- a/pkgs/development/python-modules/explorerscript/default.nix
+++ b/pkgs/development/python-modules/explorerscript/default.nix
@@ -49,6 +49,10 @@ buildPythonPackage rec {
 
   dontUseCmakeConfigure = true;
 
+  pythonRelaxDeps = [
+    "igraph"
+  ];
+
   propagatedBuildInputs = [
     igraph
     pybind11
