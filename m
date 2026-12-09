From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/35] cosmic-bg: cosmic-wallpapers -> cosmic-theme-bundles
Date: Wed, 09 Dec 2026 11:20:54 +0000
Message-ID: <599787.patch.462b89067d5b@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/462b89067d5b1bbc2a6c1697c11eef2fa3d7b337
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98778ba66847456b39ec891f628c76843ba20551)
---
 pkgs/by-name/co/cosmic-bg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
index e2d043f66410..991ddef3f1f1 100644
--- a/pkgs/by-name/co/cosmic-bg/package.nix
+++ b/pkgs/by-name/co/cosmic-bg/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
-  cosmic-wallpapers,
+  cosmic-theme-bundles,
   libcosmicAppHook,
   just,
   nasm,
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace config/src/lib.rs data/v1/all \
       --replace-fail '/usr/share/backgrounds/cosmic/system76-cosmic-dark.png' \
-      "${cosmic-wallpapers}/share/backgrounds/cosmic/system76-cosmic-dark.png"
+      "${cosmic-theme-bundles}/share/backgrounds/cosmic/system76-cosmic-dark.png"
   '';
 
   cargoHash = "sha256-ZMuBFfNzzj4Tr+MBxQ+mBU0VGi3NdJ+o2RlmW3yrGXo=";
