From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mono: 6.14.0 -> 6.14.1
Date: Sun, 18 May 2025 20:36:01 +0000
Message-ID: <408492.patch.41288f7e0886@nixpkgs.nixlore.dev>
In-Reply-To: <408492@nixpkgs.nixlore.dev>
References: <408492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408492/commits/41288f7e0886b40b3caa6c386c5fc95e6791e73e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b0319a96fbb1ad3513269e370c855cfd77b1ba02)
---
 pkgs/development/compilers/mono/6.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/mono/6.nix b/pkgs/development/compilers/mono/6.nix
index e2b684473a93..dd525c645214 100644
--- a/pkgs/development/compilers/mono/6.nix
+++ b/pkgs/development/compilers/mono/6.nix
@@ -4,11 +4,11 @@
   fetchpatch,
 }:
 
-callPackage ./generic.nix (rec {
-  version = "6.14.0";
+callPackage ./generic.nix rec {
+  version = "6.14.1";
   src = fetchurl {
     url = "https://dl.winehq.org/mono/sources/mono/mono-${version}.tar.xz";
-    hash = "sha256-bdZLOQD15dX1UBbYnM92NchznLszzbgcHDthYi6R1RA=";
+    hash = "sha256-MCTJfAvIy81hHEAdX5lFKHBBCM6zHzGyjepHgwBNCCA=";
   };
   extraPatches = [
     # https://gitlab.winehq.org/mono/mono/-/merge_requests/101
@@ -18,4 +18,4 @@ callPackage ./generic.nix (rec {
       hash = "sha256-qyc3t1OyDzWBSnNW+W2YpdgFfTBs1Ew13jwdGKs09u0=";
     })
   ];
-})
+}
