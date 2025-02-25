From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alpaca: 4.0.1 -> 5.0.5
Date: Tue, 25 Feb 2025 11:16:00 +0000
Message-ID: <384988.patch.39ab87d02269@nixpkgs.nixlore.dev>
In-Reply-To: <384988@nixpkgs.nixlore.dev>
References: <384988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384988/commits/39ab87d022695b9ee804927bf367f2e211612f43
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Jeffser/Alpaca/compare/4.0.1...5.0.5
Changelog:
https://github.com/Jeffser/Alpaca/releases/tag/5.0.5
https://github.com/Jeffser/Alpaca/releases/tag/5.0.1
https://github.com/Jeffser/Alpaca/releases/tag/5.0.0
---
 pkgs/by-name/al/alpaca/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index 4787f82ed1d6..ec7471afc2ea 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -20,14 +20,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "alpaca";
-  version = "4.0.1";
+  version = "5.0.5";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "Jeffser";
     repo = "Alpaca";
     tag = version;
-    hash = "sha256-BTTqSYoyhtFh+sk95hTNpg9AK/mdnXKz3hy/nqSbSTQ=";
+    hash = "sha256-VfD10mMlRNi6Ye3IXy60ygx9DGTpzG06T6zQLm+8dFo=";
   };
 
   nativeBuildInputs = [
@@ -58,6 +58,7 @@ python3Packages.buildPythonApplication rec {
     odfpy
     pyicu
     matplotlib
+    openai
   ];
 
   dontWrapGApps = true;
@@ -95,6 +96,6 @@ python3Packages.buildPythonApplication rec {
       aleksana
       Gliczy
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
