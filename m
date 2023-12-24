From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] cinnamon.cinnamon-common: 6.0.2 -> 6.0.3
Date: Sun, 24 Dec 2023 11:17:22 +0000
Message-ID: <276453.patch.71cf4b8a19f8@nixpkgs.nixlore.dev>
In-Reply-To: <276453@nixpkgs.nixlore.dev>
References: <276453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276453/commits/71cf4b8a19f88256a82e3a29951388cf5afd65cb
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon/compare/6.0.2...6.0.3
---
 pkgs/desktops/cinnamon/cinnamon-common/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index 2d3d3be5092f..2f6f2f77ba4c 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -71,13 +71,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "cinnamon-common";
-  version = "6.0.2";
+  version = "6.0.3";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon";
     rev = version;
-    hash = "sha256-/kjl/0Qdro6H3fMfs1dA0Zf/GT5Z4s6kK4vB+EBKw0g=";
+    hash = "sha256-8Y+WUnNQ4p/JeUR4q6Ti6HdoN5bghXs6XJsuWGY66S4=";
   };
 
   patches = [
