From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayfarer: 1.2.4 -> 1.2.4-unstable-2025-04-12
Date: Sat, 17 May 2025 15:20:02 +0000
Message-ID: <408015.patch.5e15dfdd5634@nixpkgs.nixlore.dev>
In-Reply-To: <408015@nixpkgs.nixlore.dev>
References: <408015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408015/commits/5e15dfdd5634150dcb1dbba235dbcd4648515e7e
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the package build
---
 pkgs/by-name/wa/wayfarer/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayfarer/package.nix b/pkgs/by-name/wa/wayfarer/package.nix
index d9d03e709e6d..21d90646be7e 100644
--- a/pkgs/by-name/wa/wayfarer/package.nix
+++ b/pkgs/by-name/wa/wayfarer/package.nix
@@ -17,13 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wayfarer";
-  version = "1.2.4";
+  version = "1.2.4-unstable-2025-04-12";
 
   src = fetchFromGitHub {
     owner = "stronnag";
     repo = "wayfarer";
-    rev = finalAttrs.version;
-    hash = "sha256-Vuiy2SjpK2T1ekbwa/KyIFa1V4BJsnJRIj4b+Yx0VEw=";
+    # branch development - has new gtk4 code
+    rev = "2517004bb3c48653100f0c6a6da16fde7927755e";
+    hash = "sha256-ULmkjyBuqVwsFbLOdvqxvsAH1EF7zXFEBhU//nsV5sU=";
   };
 
   postPatch = ''
