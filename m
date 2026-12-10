From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bombsquad: 1.8.6 -> 1.8.10
Date: Thu, 10 Dec 2026 10:05:31 +0000
Message-ID: <600263.patch.4d4a2a21f089@nixpkgs.nixlore.dev>
In-Reply-To: <600263@nixpkgs.nixlore.dev>
References: <600263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600263/commits/4d4a2a21f089c0aa0ab296adac73fc1688ef4711
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bombsquad/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
index 216b0a0391f1..d08490e98365 100644
--- a/pkgs/by-name/bo/bombsquad/package.nix
+++ b/pkgs/by-name/bo/bombsquad/package.nix
@@ -26,11 +26,11 @@ let
   archives = {
     x86_64-linux = {
       name = "BombSquad_Linux_x86_64";
-      hash = "sha256-7Y29LfPD5xbnmtCscfo7i03QgAnSPGI9WSR1pwBb8kg=";
+      hash = "sha256-djIwSkib3jU+w3yO4vRkQ+J0gcjEnRmDc9Z0B8aPFkU=";
     };
     aarch64-linux = {
       name = "BombSquad_Linux_Arm64";
-      hash = "sha256-wToTflonUCtZrP5/zYB/6axTBzTkx1W2ZsW9dRtIJ94=";
+      hash = "sha256-pFQBDQVxGvrS7WbANxtvNkzfU2rf6PPymIo5EiwS3RM=";
     };
   };
 
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Note: This version trails behind the latest version by one since the latest
   # version sometimes gets replaced for minor updates. The builds in /old/ are
   # stable.
-  version = "1.8.6";
+  version = "1.8.10";
 
   src = fetchurl {
     url = archiveUrl archive.name finalAttrs.version;
