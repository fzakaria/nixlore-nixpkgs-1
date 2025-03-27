From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: build against sdl3
Date: Thu, 27 Mar 2025 10:13:54 +0000
Message-ID: <393673.patch.146896ed5f23@nixpkgs.nixlore.dev>
In-Reply-To: <393673@nixpkgs.nixlore.dev>
References: <393673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393673/commits/146896ed5f23b8e3fc3b3fa92672008b623579ee
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sdl3 based client was stabilized in freerdp 3.9.0 release [1].

[1] https://www.freerdp.com/2024/10/21/3_9_0-release
---
 pkgs/by-name/fr/freerdp/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index f8a72d6f8010..e345b300bb56 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -43,9 +43,9 @@
   libpulseaudio,
   cups,
   pcsclite,
-  SDL2,
-  SDL2_ttf,
-  SDL2_image,
+  sdl3,
+  sdl3-ttf,
+  sdl3-image,
   systemd,
   libjpeg_turbo,
   libkrb5,
@@ -136,9 +136,9 @@ stdenv.mkDerivation (finalAttrs: {
       pcre2
       pcsclite
       pkcs11helper
-      SDL2
-      SDL2_ttf
-      SDL2_image
+      sdl3
+      sdl3-ttf
+      sdl3-image
       uriparser
       zlib
     ]
