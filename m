From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cosmic-comp: add libdisplay-info dependency
Date: Fri, 21 Mar 2025 09:28:26 +0000
Message-ID: <391787.patch.5107cc35fb4a@nixpkgs.nixlore.dev>
In-Reply-To: <391787@nixpkgs.nixlore.dev>
References: <391787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391787/commits/5107cc35fb4a0a1268da40de9cc98c4258cd0d6d
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was added as a dependency for newer versions of
cosmic-comp
---
 pkgs/by-name/co/cosmic-comp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
index d1b15ea87d5d..3859c74bb47c 100644
--- a/pkgs/by-name/co/cosmic-comp/package.nix
+++ b/pkgs/by-name/co/cosmic-comp/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   libcosmicAppHook,
   pkg-config,
+  libdisplay-info,
   libgbm,
   libinput,
   pixman,
@@ -39,6 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    libdisplay-info
     libgbm
     libinput
     pixman
