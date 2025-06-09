From: =?utf-8?q?Carl_Thom=C3=A9?= <carlthome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mir-eval: remove unused dependencies
Date: Mon, 09 Jun 2025 20:02:34 +0000
Message-ID: <415404.patch.458f319c6074@nixpkgs.nixlore.dev>
In-Reply-To: <415404@nixpkgs.nixlore.dev>
References: <415404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415404/commits/458f319c60741aefb74ff357c7a5d3506104d0c7
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mir-eval/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/mir-eval/default.nix b/pkgs/development/python-modules/mir-eval/default.nix
index 603fba5879bf..c099346f3620 100644
--- a/pkgs/development/python-modules/mir-eval/default.nix
+++ b/pkgs/development/python-modules/mir-eval/default.nix
@@ -2,8 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  future,
-  six,
   numpy,
   scipy,
   matplotlib,
@@ -21,8 +19,6 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    future
-    six
     numpy
     scipy
     matplotlib
