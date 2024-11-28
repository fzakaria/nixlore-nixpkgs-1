From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vapoursynth-bestsource: remove cmake from `buildInputs`
Date: Thu, 28 Nov 2024 08:28:44 +0000
Message-ID: <359787.patch.3d81d6ba8d99@nixpkgs.nixlore.dev>
In-Reply-To: <359787@nixpkgs.nixlore.dev>
References: <359787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359787/commits/3d81d6ba8d997e318e7df02e55e2653d1639b1f9
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to be needed for the build to succeed.
---
 pkgs/by-name/va/vapoursynth-bestsource/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/va/vapoursynth-bestsource/package.nix b/pkgs/by-name/va/vapoursynth-bestsource/package.nix
index db4623d88ff0..2a79c16d77ef 100644
--- a/pkgs/by-name/va/vapoursynth-bestsource/package.nix
+++ b/pkgs/by-name/va/vapoursynth-bestsource/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   meson,
   ninja,
-  cmake,
   pkg-config,
   vapoursynth,
   ffmpeg,
@@ -31,7 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     meson
     ninja
-    cmake
     pkg-config
   ];
 
