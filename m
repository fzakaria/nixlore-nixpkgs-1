From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.mir-eval: 0.7 -> 0.8.2
Date: Tue, 01 Apr 2025 12:02:58 +0000
Message-ID: <395156.patch.9a5d1290f5fd@nixpkgs.nixlore.dev>
In-Reply-To: <395156@nixpkgs.nixlore.dev>
References: <395156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395156/commits/9a5d1290f5fd132f28a443f49cf7540ff4535a00
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/mir-eval/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mir-eval/default.nix b/pkgs/development/python-modules/mir-eval/default.nix
index d94f6b97cc4d..603fba5879bf 100644
--- a/pkgs/development/python-modules/mir-eval/default.nix
+++ b/pkgs/development/python-modules/mir-eval/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "mir-eval";
-  version = "0.7";
+  version = "0.8.2";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "mir_eval";
     inherit version;
-    hash = "sha256-4f66pXZsZadUXCoXCyQUkPR6mJhzcLHgZ0JCTF3r5l4=";
+    hash = "sha256-FBo+EZMnaIn8MukRVH5z3LPoKe6M/qYPe7zWM8B5JWk=";
   };
 
   propagatedBuildInputs = [
