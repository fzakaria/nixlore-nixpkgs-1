From: "Joel Baranick" <jbaranick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copier: 9.2.0 -> 9.4.1
Date: Thu, 12 Dec 2024 16:22:38 +0000
Message-ID: <364648.patch.b0e9be3ec118@nixpkgs.nixlore.dev>
In-Reply-To: <364648@nixpkgs.nixlore.dev>
References: <364648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364648/commits/b0e9be3ec1186e034e7e333850172d949320b1d4
X-GitHub-Login: kadaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copier/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copier/package.nix b/pkgs/by-name/co/copier/package.nix
index 2bbec86bbdc6..f19d567b70ed 100644
--- a/pkgs/by-name/co/copier/package.nix
+++ b/pkgs/by-name/co/copier/package.nix
@@ -7,7 +7,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "copier";
-  version = "9.2.0";
+  version = "9.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication rec {
     postFetch = ''
       rm $out/tests/demo/doc/ma*ana.txt
     '';
-    hash = "sha256-fjZ2ieyyFvm5LdCoKLhOffWZusYbZEGebR8o7PDF8wc=";
+    hash = "sha256-bNz3xFYksgdN9iXbkZIHWsHpRa9aICxBZmzy/t0+3z0=";
   };
 
   POETRY_DYNAMIC_VERSIONING_BYPASS = version;
