From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.deepin-draw: 6.0.5 -> 6.0.10
Date: Thu, 30 Nov 2023 16:23:04 +0000
Message-ID: <271224.patch.4b8b430cf895@nixpkgs.nixlore.dev>
In-Reply-To: <271224@nixpkgs.nixlore.dev>
References: <271224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271224/commits/4b8b430cf895ebfc4460ede4369d718afec600f9
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/linuxdeepin/deepin-draw/compare/6.0.5...6.0.10
---
 pkgs/desktops/deepin/apps/deepin-draw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/deepin/apps/deepin-draw/default.nix b/pkgs/desktops/deepin/apps/deepin-draw/default.nix
index c07ca9e0b880..065b05a9d5ad 100644
--- a/pkgs/desktops/deepin/apps/deepin-draw/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-draw/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "deepin-draw";
-  version = "6.0.5";
+  version = "6.0.10";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "sha256-WeubXsshN4tUlIwEHTxHXv1L2dvJ2DZ6qtSPyiVtc98=";
+    hash = "sha256-1YN8W3aBKqgJAB/vzG0s8VcjgVpTiMmSi4ebvFrmktI=";
   };
 
   postPatch = ''
