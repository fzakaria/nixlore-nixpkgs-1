From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] eintopf: 0.14.1 -> 0.14.2
Date: Tue, 03 Dec 2024 13:34:18 +0000
Message-ID: <361451.patch.142bb4e03f9c@nixpkgs.nixlore.dev>
In-Reply-To: <361451@nixpkgs.nixlore.dev>
References: <361451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361451/commits/142bb4e03f9c5399b326b1f3d05ea082688290a5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef8c5ac5a5242b0dc339fdeb7dcf4b2228d61605)
---
 pkgs/by-name/ei/eintopf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ei/eintopf/package.nix b/pkgs/by-name/ei/eintopf/package.nix
index fddd943b7af6..50e4b4202321 100644
--- a/pkgs/by-name/ei/eintopf/package.nix
+++ b/pkgs/by-name/ei/eintopf/package.nix
@@ -6,13 +6,13 @@
 }:
 
 let
-  version = "0.14.1";
+  version = "0.14.2";
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "Klasse-Methode";
     repo = "eintopf";
     rev = "v${version}";
-    hash = "sha256-+QEAUyAqFLcc3bhGI3v4FxhDt+3P6vBnxWsFPp56lfg=";
+    hash = "sha256-38lVbgAjKsg/yXGFmIdw4KmvfIDCAE3K6qhvza3c+dU=";
   };
   frontend = callPackage ./frontend.nix { inherit src version; };
 in
@@ -21,7 +21,7 @@ buildGoModule rec {
   pname = "eintopf";
   inherit version src;
 
-  vendorHash = "sha256-ODVCZWxkPWW8ZlONiVXwVQalsLIUl9x512JimLAUm6U=";
+  vendorHash = "sha256-ysAgyaewREI8TaMnKH+kh33QT6AN1eLhog35lv7CbVU=";
 
   ldflags = [
     "-s"
