From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] folly: 2024.03.11.00 -> 2024.11.18.00
Date: Sat, 30 Nov 2024 14:18:29 +0000
Message-ID: <360437.patch.3befdb133baa@nixpkgs.nixlore.dev>
In-Reply-To: <360437@nixpkgs.nixlore.dev>
References: <360437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360437/commits/3befdb133baa6cf611d61d20dff0a295742bf136
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/folly/compare/refs/tags/v2024.03.11.00...v2024.11.18.00
(cherry picked from commit d4c26774d5eb78e3374a8131934ea1f51b533cff)
(cherry picked from commit 7a3765484d496be77bd778780c1059c6b951190d)
---
 pkgs/by-name/fo/folly/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 94fdacf323a4..f4ab18b34a71 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -10,6 +10,7 @@
 
   boost,
   double-conversion,
+  fast-float,
   gflags,
   glog,
   libevent,
@@ -34,7 +35,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "folly";
-  version = "2024.03.11.00";
+  version = "2024.11.18.00";
 
   # split outputs to reduce downstream closure sizes
   outputs = [
@@ -46,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "folly";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-INvWTw27fmVbKQIT9ebdRGMCOIzpc/NepRN2EnKLJx0=";
+    hash = "sha256-CX4YzNs64yeq/nDDaYfD5y8GKrxBueW4y275edPoS0c=";
   };
 
   nativeBuildInputs = [
@@ -60,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       boost
       double-conversion
+      fast-float
       gflags
       glog
       libevent
