From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.babelfont: 3.0.5 -> 3.0.6
Date: Fri, 08 Nov 2024 19:45:17 +0000
Message-ID: <354574.patch.c64c064437f5@nixpkgs.nixlore.dev>
In-Reply-To: <354574@nixpkgs.nixlore.dev>
References: <354574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354574/commits/c64c064437f5119f616fd7a494dcffe6f30ecaf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/babelfont/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/babelfont/default.nix b/pkgs/development/python-modules/babelfont/default.nix
index cc64639537e1..cfaad9242396 100644
--- a/pkgs/development/python-modules/babelfont/default.nix
+++ b/pkgs/development/python-modules/babelfont/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "babelfont";
-  version = "3.0.5";
+  version = "3.0.6";
   pyproject = true;
 
   # PyPI source tarballs omit tests, fetch from Github instead
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "simoncozens";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-9PEOkkm7qH4ExiJJKrTZX5Ph/urtOyFsy7jjtFepncU=";
+    hash = "sha256-kbL6z5610A41bfbDm0nyyh1tv+7SeXx8vvXxwLcTZL0=";
   };
 
   build-system = [
