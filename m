From: "willow" <52585984+Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] assimp: remove boost
Date: Sat, 12 Apr 2025 14:01:12 +0000
Message-ID: <398149.patch.741e5a9ed28f@nixpkgs.nixlore.dev>
In-Reply-To: <398149@nixpkgs.nixlore.dev>
References: <398149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398149/commits/741e5a9ed28fc58afe52b7a685c04a3c8485f417
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/assimp/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/as/assimp/package.nix b/pkgs/by-name/as/assimp/package.nix
index 4aaa2ed60876..33a3a0b5de58 100644
--- a/pkgs/by-name/as/assimp/package.nix
+++ b/pkgs/by-name/as/assimp/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  boost,
   zlib,
 }:
 
@@ -25,7 +24,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
-    boost
     zlib
   ];
 
