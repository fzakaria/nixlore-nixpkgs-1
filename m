From: "Dee Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gucharmap: 15.1.5 -> 16.0.1
Date: Thu, 26 Sep 2024 23:02:06 +0000
Message-ID: <344755.patch.8039b13d00fd@nixpkgs.nixlore.dev>
In-Reply-To: <344755@nixpkgs.nixlore.dev>
References: <344755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344755/commits/8039b13d00fd1910ea706591086ca88e80c45ddb
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/GNOME/gucharmap/-/compare/15.1.5...16.0.1
---
 pkgs/by-name/gu/gucharmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/gucharmap/package.nix b/pkgs/by-name/gu/gucharmap/package.nix
index c22eae151402..f6fd425d434b 100644
--- a/pkgs/by-name/gu/gucharmap/package.nix
+++ b/pkgs/by-name/gu/gucharmap/package.nix
@@ -45,7 +45,7 @@ let
   };
 in stdenv.mkDerivation (finalAttrs: {
   pname = "gucharmap";
-  version = "15.1.5";
+  version = "16.0.1";
 
   outputs = [ "out" "lib" "dev" "devdoc" ];
 
@@ -54,7 +54,7 @@ in stdenv.mkDerivation (finalAttrs: {
     owner = "GNOME";
     repo = "gucharmap";
     rev = finalAttrs.version;
-    hash = "sha256-PG86D8QvqHdmo3aJseCerngmuWUqtSMdWzbixWE2HOQ=";
+    hash = "sha256-eQ27TIggwQ2RjDQO5ytVrUT7iNtbP5HOwMcpzweMW8A=";
   };
 
   strictDeps = true;
