From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxConsoleTools: drop SDL
Date: Thu, 22 May 2025 13:54:01 +0000
Message-ID: <409772.patch.3fe7caccd7a5@nixpkgs.nixlore.dev>
In-Reply-To: <409772@nixpkgs.nixlore.dev>
References: <409772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409772/commits/3fe7caccd7a56fc5ab59ec0cfc8805ddc302bab0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the readme states the requirement is SDL 1.2 in the NEWS file they state it has switched to SDL2.
---
 pkgs/by-name/li/linuxConsoleTools/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/linuxConsoleTools/package.nix b/pkgs/by-name/li/linuxConsoleTools/package.nix
index 323c83b9d26b..f9aeeae682c8 100644
--- a/pkgs/by-name/li/linuxConsoleTools/package.nix
+++ b/pkgs/by-name/li/linuxConsoleTools/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   pkg-config,
-  SDL,
   SDL2,
 }:
 
@@ -18,7 +17,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    SDL
     SDL2
   ];
 
