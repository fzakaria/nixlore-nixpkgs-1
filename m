From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] aonsoku: remove incorrect duplicate libsoup dependency
Date: Sun, 20 Apr 2025 11:09:53 +0000
Message-ID: <400316.patch.2d24925eff8f@nixpkgs.nixlore.dev>
In-Reply-To: <400316@nixpkgs.nixlore.dev>
References: <400316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400316/commits/2d24925eff8fc37a03695edec77529bb9ad9e988
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ao/aonsoku/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ao/aonsoku/package.nix b/pkgs/by-name/ao/aonsoku/package.nix
index c2ab26c2dbf7..03fa9cc13a3d 100644
--- a/pkgs/by-name/ao/aonsoku/package.nix
+++ b/pkgs/by-name/ao/aonsoku/package.nix
@@ -8,7 +8,6 @@
   pkg-config,
   wrapGAppsHook3,
   openssl,
-  libsoup_2_4,
   webkitgtk_4_1,
   glib-networking,
   nix-update-script,
@@ -48,7 +47,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
-    libsoup_2_4
     webkitgtk_4_1
     glib-networking
   ];
