From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liferea: 1.16-RC1 -> 1.16-RC2
Date: Sun, 02 Mar 2025 15:55:10 +0000
Message-ID: <386409.patch.b8e973da78ff@nixpkgs.nixlore.dev>
In-Reply-To: <386409@nixpkgs.nixlore.dev>
References: <386409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386409/commits/b8e973da78ff3d27f0921e09401e7b5d27fd1142
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/lwindolf/liferea/commit/a33d641660d0f1c9d45f074faa3ccaa9f31fb71e
---
 pkgs/by-name/li/liferea/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liferea/package.nix b/pkgs/by-name/li/liferea/package.nix
index 2bb9eb4d7a86..270a2a49e7b9 100644
--- a/pkgs/by-name/li/liferea/package.nix
+++ b/pkgs/by-name/li/liferea/package.nix
@@ -26,11 +26,11 @@
 
 stdenv.mkDerivation rec {
   pname = "liferea";
-  version = "1.16-RC1";
+  version = "1.16-RC2";
 
   src = fetchurl {
     url = "https://github.com/lwindolf/${pname}/releases/download/v${version}/${pname}-${version}.tar.bz2";
-    hash = "sha256-V9Ai0EYj7WXMUSAC3yglzU7FbdTn9HM1L4TBDNNg/xo=";
+    hash = "sha256-yOfePUcr6NauNQjkWnSxPD5tJSqx5OSTFGUxOz3hDhg=";
   };
 
   nativeBuildInputs = [
