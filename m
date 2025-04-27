From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] littlenavmap: 3.0.16 -> 3.0.17
Date: Sun, 27 Apr 2025 12:12:18 +0000
Message-ID: <402265.patch.6fbc2a638536@nixpkgs.nixlore.dev>
In-Reply-To: <402265@nixpkgs.nixlore.dev>
References: <402265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402265/commits/6fbc2a63853669169f2d5ba5305e4db8804ee8a6
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/littlenavmap/atools.nix  | 4 ++--
 pkgs/by-name/li/littlenavmap/package.nix | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/littlenavmap/atools.nix b/pkgs/by-name/li/littlenavmap/atools.nix
index c24c675f3c3c..3072f02f4e55 100644
--- a/pkgs/by-name/li/littlenavmap/atools.nix
+++ b/pkgs/by-name/li/littlenavmap/atools.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "atools";
-  version = "4.0.16";
+  version = "4.0.17";
 
   src = fetchFromGitHub {
     owner = "albar965";
     repo = "atools";
     tag = "v${version}";
-    hash = "sha256-wPDE2CUHrf/WoksInYZ9UBEBMISqIkBYcMVu0NaxbmE=";
+    hash = "sha256-R5CbMdT8UsPiiIXFhmdAmNa1fKLPfUrWunlbwsHOVow=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/li/littlenavmap/package.nix b/pkgs/by-name/li/littlenavmap/package.nix
index 3648037ef2eb..8ebe6e9dce63 100644
--- a/pkgs/by-name/li/littlenavmap/package.nix
+++ b/pkgs/by-name/li/littlenavmap/package.nix
@@ -14,7 +14,7 @@ let
     src = fetchFromGitHub {
       owner = "albar965";
       repo = "marble";
-      rev = "722acf7f8d79023f6c6a761063645a1470bb3935";
+      rev = "722acf7f8d79023f6c6a761063645a1470bb3935"; # branch lnm/1.1
       hash = "sha256-5GSa+xIQS9EgJXxMFUOA5jTtHJ6Dl4C9yAkFPIOrgo8=";
     };
 
@@ -69,13 +69,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: rec {
   inherit pname;
-  version = "3.0.16";
+  version = "3.0.17";
 
   src = fetchFromGitHub {
     owner = "albar965";
     repo = "littlenavmap";
-    rev = "v${version}";
-    hash = "sha256-QUgQV8WOAVowjGFpNbzl32gksQ2OnWtLfrJmBK2lJ6M=";
+    tag = "v${version}";
+    hash = "sha256-/1YB2uEQzT0K6IylpWDqOaMSENDR9GuyJNty+2C8kXM=";
   };
 
   nativeBuildInputs = [
