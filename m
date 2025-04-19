From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] offat: relax rich
Date: Sat, 19 Apr 2025 11:51:55 +0000
Message-ID: <400054.patch.70744696dbcd@nixpkgs.nixlore.dev>
In-Reply-To: <400054@nixpkgs.nixlore.dev>
References: <400054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400054/commits/70744696dbcdbdedddbcc6b24e7efe611d093e59
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/of/offat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/of/offat/package.nix b/pkgs/by-name/of/offat/package.nix
index af338a75adb4..2f784f559e62 100644
--- a/pkgs/by-name/of/offat/package.nix
+++ b/pkgs/by-name/of/offat/package.nix
@@ -19,6 +19,7 @@ python3.pkgs.buildPythonApplication rec {
   sourceRoot = "${src.name}/src";
 
   pythonRelaxDeps = [
+    "rich"
     "setuptools"
     "tenacity"
   ];
