From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite3-to-mysql: 2.3.2 -> 2.4.0
Date: Thu, 27 Mar 2025 10:25:33 +0000
Message-ID: <393678.patch.7c4ffbd2f57a@nixpkgs.nixlore.dev>
In-Reply-To: <393678@nixpkgs.nixlore.dev>
References: <393678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393678/commits/7c4ffbd2f57abff5018e6af98e8d531c75add5ac
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/techouse/sqlite3-to-mysql/releases/tag/v2.4.0

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/sq/sqlite3-to-mysql/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sq/sqlite3-to-mysql/package.nix b/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
index 5ec42ba23d1d..f4993d52c1b5 100644
--- a/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
+++ b/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
@@ -10,16 +10,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "sqlite3-to-mysql";
-  version = "2.3.2";
+  version = "2.4.0";
   format = "pyproject";
 
-  disabled = python3Packages.pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "techouse";
     repo = "sqlite3-to-mysql";
     tag = "v${version}";
-    hash = "sha256-2zylVnPlptPCxUFwU9j9g//T5fzPJgXc3hQc6iMoLLE=";
+    hash = "sha256-1XYDCHR1GitMr6wgpj+roCzf5q4tMr6eGLMWzZgzpBY=";
   };
 
   build-system = with python3Packages; [
