From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.gassist-text: 0.0.11 -> 0.0.12
Date: Wed, 26 Mar 2025 19:27:47 +0000
Message-ID: <393473.patch.ffdc8eefaabf@nixpkgs.nixlore.dev>
In-Reply-To: <393473@nixpkgs.nixlore.dev>
References: <393473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393473/commits/ffdc8eefaabf1f6619a8cb95590e040acf083071
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tronikos/gassist_text/compare/refs/tags/0.0.11...0.0.12

Changelog: https://github.com/tronikos/gassist_text/releases/tag/0.0.12
---
 pkgs/development/python-modules/gassist-text/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gassist-text/default.nix b/pkgs/development/python-modules/gassist-text/default.nix
index 63e3b4bcedcf..bb04045e58f5 100644
--- a/pkgs/development/python-modules/gassist-text/default.nix
+++ b/pkgs/development/python-modules/gassist-text/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "gassist-text";
-  version = "0.0.11";
+  version = "0.0.12";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "tronikos";
     repo = "gassist_text";
     tag = version;
-    hash = "sha256-XFHyI48TuPBJjHA4dLSpYv62Y5zK0knrIqNKBoWnEeU=";
+    hash = "sha256-ToHkep+jcPcl5t05jmzRTX2QAhJRW2R+Qyhwt/zpIfc=";
   };
 
   nativeBuildInputs = [ setuptools ];
