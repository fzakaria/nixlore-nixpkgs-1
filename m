From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abcm2ps: 8.14.15 -> 8.14.17
Date: Sun, 11 May 2025 03:40:30 +0000
Message-ID: <406048.patch.748564008807@nixpkgs.nixlore.dev>
In-Reply-To: <406048@nixpkgs.nixlore.dev>
References: <406048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406048/commits/748564008807ec24582b7992734e7df831ac2883
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abcm2ps/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ab/abcm2ps/package.nix b/pkgs/by-name/ab/abcm2ps/package.nix
index 873bbebcd36e..41633768c0ae 100644
--- a/pkgs/by-name/ab/abcm2ps/package.nix
+++ b/pkgs/by-name/ab/abcm2ps/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchfossil,
   docutils,
   pkg-config,
   freetype,
@@ -11,13 +11,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "abcm2ps";
-  version = "8.14.15";
+  version = "8.14.17";
 
-  src = fetchFromGitHub {
-    owner = "leesavide";
-    repo = "abcm2ps";
+  src = fetchfossil {
+    url = "https://chiselapp.com/user/moinejf/repository/abcm2ps";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0ZSMKARX16/33sIWR8LOVOFblI/Q+iZgnfVq/xqRMnI=";
+    hash = "sha256-YA36wfj7owKu/KyWgCj6U8EJEh831cFtQj4/JtH6kVg=";
   };
 
   configureFlags = [
