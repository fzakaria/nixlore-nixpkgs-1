From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btfs: 2.24 -> 3.1
Date: Sat, 24 May 2025 07:19:21 +0000
Message-ID: <410428.patch.c4664109c681@nixpkgs.nixlore.dev>
In-Reply-To: <410428@nixpkgs.nixlore.dev>
References: <410428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410428/commits/c4664109c6818a34f69052c44bb46424dc491f2d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5fa3d5d187d187372e16cc3085e995c5330333cc)
---
 pkgs/by-name/bt/btfs/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bt/btfs/package.nix b/pkgs/by-name/bt/btfs/package.nix
index b24519e5b0f2..291388e58e43 100644
--- a/pkgs/by-name/bt/btfs/package.nix
+++ b/pkgs/by-name/bt/btfs/package.nix
@@ -6,20 +6,20 @@
   pkg-config,
   python3,
   boost,
-  fuse,
+  fuse3,
   libtorrent-rasterbar,
   curl,
 }:
 
 stdenv.mkDerivation rec {
   pname = "btfs";
-  version = "2.24";
+  version = "3.1";
 
   src = fetchFromGitHub {
     owner = "johang";
     repo = "btfs";
     rev = "v${version}";
-    sha256 = "sha256-fkS0U/MqFRQNi+n7NE4e1cnNICvfST2IQ9FMoJUyj6w=";
+    sha256 = "sha256-JuofC4TpbZ56qiUrHeoK607YHVbwqwLGMIdUpsTm9Ic=";
   };
 
   nativeBuildInputs = [
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     boost
-    fuse
+    fuse3
     libtorrent-rasterbar
     curl
     python3
