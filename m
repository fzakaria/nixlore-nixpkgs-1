From: =?utf-8?b?4punLTQ0MDcyOSBbc29waGllXQ==?= <sophie@999eagle.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searxng: 0-unstable-2024-10-05 -> 0-unstable-2024-11-17
Date: Thu, 21 Nov 2024 14:53:40 +0000
Message-ID: <357918.patch.56a9afecffc1@nixpkgs.nixlore.dev>
In-Reply-To: <357918@nixpkgs.nixlore.dev>
References: <357918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357918/commits/56a9afecffc159da40341b2a9a7c36294b9ea01a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef02dff02c577393d09c8c00c13733267d40aeba)
---
 pkgs/by-name/se/searxng/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index ebb545933a1d..39857dd8d7e6 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -8,13 +8,13 @@
 python3.pkgs.toPythonModule (
   python3.pkgs.buildPythonApplication rec {
     pname = "searxng";
-    version = "0-unstable-2024-10-05";
+    version = "0-unstable-2024-11-17";
 
     src = fetchFromGitHub {
       owner = "searxng";
       repo = "searxng";
-      rev = "e7a4d7d7c3d688b69737f2b1ecd23571f5e3a0b9";
-      hash = "sha256-JfcB19Tfk5e7DyArzz9TNjidOZjkSxTLEU3ZhE105qs=";
+      rev = "10d3af84b833ab2f2d1095efa3a7ba240ffb32fc";
+      hash = "sha256-dXALuiPCzK0Az64Fj9ygsNFoPKf0oJ2LyZDeg00Bfyo=";
     };
 
     postPatch = ''
@@ -52,10 +52,11 @@ python3.pkgs.toPythonModule (
         brotli
         jinja2
         lxml
+        msgspec
         pygments
-        pytomlpp
         pyyaml
         redis
+        typer
         uvloop
         setproctitle
         httpx
