From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.uarray: 0.9.1 -> 0.9.2
Date: Tue, 14 Jan 2025 23:39:09 +0000
Message-ID: <373888.patch.9c305643d2ff@nixpkgs.nixlore.dev>
In-Reply-To: <373888@nixpkgs.nixlore.dev>
References: <373888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373888/commits/9c305643d2ff4b2b2826ea660290f6350eb6f741
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/Quansight-Labs/uarray/compare/0.9.1...0.9.2
---
 pkgs/development/python-modules/uarray/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uarray/default.nix b/pkgs/development/python-modules/uarray/default.nix
index ed7968ebd9f2..aff3471aa932 100644
--- a/pkgs/development/python-modules/uarray/default.nix
+++ b/pkgs/development/python-modules/uarray/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "uarray";
-  version = "0.9.1";
+  version = "0.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Quansight-Labs";
     repo = pname;
     tag = version;
-    hash = "sha256-6dOi7+quWvASl2RHetULK5zixHFJlj/D6667o99ceSs=";
+    hash = "sha256-eCrmmP+9TI+T8Km8MOz0EqseneFwPizlnZloK5yNLcM=";
   };
 
   build-system = [
