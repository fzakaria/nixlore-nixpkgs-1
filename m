From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] csvkit: 1.2.0 -> 1.3.0
Date: Sat, 20 Jan 2024 13:55:08 +0000
Message-ID: <282340.patch.6095ac911c90@nixpkgs.nixlore.dev>
In-Reply-To: <282340@nixpkgs.nixlore.dev>
References: <282340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282340/commits/6095ac911c9085c92e4759f7632481cd0c0dd335
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csvkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cs/csvkit/package.nix b/pkgs/by-name/cs/csvkit/package.nix
index ea158b5b1ac7..bdd66083fd08 100644
--- a/pkgs/by-name/cs/csvkit/package.nix
+++ b/pkgs/by-name/cs/csvkit/package.nix
@@ -5,7 +5,7 @@
 
 let
   pname = "csvkit";
-  version = "1.2.0";
+  version = "1.3.0";
   pythonEnv = python3;
 in
 pythonEnv.pkgs.buildPythonApplication {
@@ -14,7 +14,7 @@ pythonEnv.pkgs.buildPythonApplication {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-+Sc3O5e3TQ4XlXhXpdUdRCEnR15CpR5iFXKxujGgGNk=";
+    hash = "sha256-uC5q4tK7QWUXEA7Lro1dhWoN/65CtxIIiBSityAeGvg=";
   };
 
   propagatedBuildInputs = with pythonEnv.pkgs; [
