From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] litestar: 2.12.1 -> 2.13.0
Date: Wed, 25 Dec 2024 13:35:22 +0000
Message-ID: <368121.patch.96380f22af03@nixpkgs.nixlore.dev>
In-Reply-To: <368121@nixpkgs.nixlore.dev>
References: <368121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368121/commits/96380f22af0380741f20db1e5ba43c76fdd5d267
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litestar/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/litestar/package.nix b/pkgs/by-name/li/litestar/package.nix
index 66c9dc2ccdd6..14d597236c96 100644
--- a/pkgs/by-name/li/litestar/package.nix
+++ b/pkgs/by-name/li/litestar/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "litestar";
-  version = "2.12.1";
+  version = "2.13.0";
   pyproject = true;
 
   build-system = with python3Packages; [
@@ -16,8 +16,8 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "litestar-org";
     repo = "litestar";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-bWo+hhSij0H9XGxpqg1/h7O8U8jjTmlaIHfCU5I4RSI=";
+    tag = "v${version}";
+    hash = "sha256-PR2DVNRtILHs7XwVi9/ZCVRJQFqfGLn1x2gpYtYjHDo=";
   };
 
   dependencies = with python3Packages; [
@@ -34,6 +34,7 @@ python3Packages.buildPythonApplication rec {
     typing-extensions
     psutil
     polyfactory
+    litestar-htmx
     trio
     cryptography
     psycopg
