From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.uplc: 0.6.9 -> 1.0.3
Date: Sat, 23 Mar 2024 14:52:06 +0000
Message-ID: <298378.patch.a4404c741dd3@nixpkgs.nixlore.dev>
In-Reply-To: <298378@nixpkgs.nixlore.dev>
References: <298378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298378/commits/a4404c741dd33253713d1ba4c9fc465b7994fce0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uplc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/uplc/default.nix b/pkgs/development/python-modules/uplc/default.nix
index a3aa8d10e7ad..369ecb4dbd67 100644
--- a/pkgs/development/python-modules/uplc/default.nix
+++ b/pkgs/development/python-modules/uplc/default.nix
@@ -15,15 +15,15 @@
 
 buildPythonPackage rec {
   pname = "uplc";
-  version = "0.6.9";
+  version = "1.0.3";
 
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "OpShin";
     repo = "uplc";
-    rev = version;
-    hash = "sha256-djJMNXijMVzMVzw8NZSe3YFRGyAPqdvr0P374Za5XkU=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-t1X2qdr6GNfSqy8PtDjR2U977xSFrloqUkbOi0o7Jak=";
   };
 
   nativeBuildInputs = [
