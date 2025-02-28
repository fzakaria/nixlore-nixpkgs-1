From: "DrymarchonShaun" <DrymarchonShaun@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] arma3-unix-launcher: 413 -> 413-unstable-2025-02-10
Date: Fri, 28 Feb 2025 01:56:01 +0000
Message-ID: <385695.patch.2a9a587af52c@nixpkgs.nixlore.dev>
In-Reply-To: <385695@nixpkgs.nixlore.dev>
References: <385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385695/commits/2a9a587af52c950d42e93ad117d9c7c05bf52c63
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc1f73bc952f0d2048db2be61af38ca39e377fdb)
---
 pkgs/by-name/ar/arma3-unix-launcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
index 6c15df4cd33a..6ba9de2b0a16 100644
--- a/pkgs/by-name/ar/arma3-unix-launcher/package.nix
+++ b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
@@ -16,13 +16,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "arma3-unix-launcher";
-  version = "413";
+  version = "413-unstable-2025-02-10";
 
   src = fetchFromGitHub {
     owner = "muttleyxd";
     repo = "arma3-unix-launcher";
-    rev = "2ea62d961522f1542d4c8e669ef5fe856916f9ec";
-    hash = "sha256-uym93mYmVj9UxT8RbwdRUyIPrQX7nZTNWUUVjxCQmVU=";
+    rev = "7d4bcb166da3bb64ef10af421619d0b00136ebd5";
+    hash = "sha256-so7fjxESUAkQfO4hO5aQTzU5lHpeJlOOfEGp0Pb89sQ=";
   };
 
   patches = [
