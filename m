From: "Martino Fontana" <tinozzo123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/77] vvvvvv: 2.4.1 -> 2.4.2
Date: Mon, 17 Mar 2025 14:18:53 +0000
Message-ID: <390686.patch.c3e0d51465f2@nixpkgs.nixlore.dev>
In-Reply-To: <390686@nixpkgs.nixlore.dev>
References: <390686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390686/commits/c3e0d51465f2745c9065af954023cfed8446e15a
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TerryCavanagh/VVVVVV/compare/2.4.1...2.4.2

Changelog: https://github.com/TerryCavanagh/VVVVVV/releases/tag/2.4.2
---
 pkgs/by-name/vv/vvvvvv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vv/vvvvvv/package.nix b/pkgs/by-name/vv/vvvvvv/package.nix
index 9b6cf47c8fdf..94d1fcb6d377 100644
--- a/pkgs/by-name/vv/vvvvvv/package.nix
+++ b/pkgs/by-name/vv/vvvvvv/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vvvvvv";
-  version = "2.4.1";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "TerryCavanagh";
     repo = "VVVVVV";
     rev = version;
-    hash = "sha256-HosrYBzx1Kh7rQIH7IAoOTPgpm4lgYOVR3MWtWX3usQ=";
+    hash = "sha256-SYXuA7RJ0x4d1Lyvmk/R2nofEt5k7OJ91X6w3sGQOhg=";
     fetchSubmodules = true;
   };
 
