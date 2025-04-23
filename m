From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tumiki-fighters: fix build
Date: Wed, 23 Apr 2025 17:36:30 +0000
Message-ID: <401185.patch.357dcb24973b@nixpkgs.nixlore.dev>
In-Reply-To: <401185@nixpkgs.nixlore.dev>
References: <401185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401185/commits/357dcb24973bfd6e5e85a5a3ab2e8b3d649d04e9
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tumiki-fighters/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tu/tumiki-fighters/package.nix b/pkgs/by-name/tu/tumiki-fighters/package.nix
index f89c6f5275b8..85bf974bcaf4 100644
--- a/pkgs/by-name/tu/tumiki-fighters/package.nix
+++ b/pkgs/by-name/tu/tumiki-fighters/package.nix
@@ -5,6 +5,7 @@
   fetchurl,
   unzip,
   gdc,
+  libGL,
   SDL,
   SDL_mixer,
   bulletml,
@@ -64,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    libGL
     SDL
     SDL_mixer
     bulletml
