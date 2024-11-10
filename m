From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xcodes: nix-rfc-format
Date: Sun, 10 Nov 2024 06:46:11 +0000
Message-ID: <354932.patch.eee079f7e129@nixpkgs.nixlore.dev>
In-Reply-To: <354932@nixpkgs.nixlore.dev>
References: <354932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354932/commits/eee079f7e129c398f594716c1ca1fa0b3ea82eab
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcodes/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xc/xcodes/package.nix b/pkgs/by-name/xc/xcodes/package.nix
index d181913cb259..bd5a56ce145d 100644
--- a/pkgs/by-name/xc/xcodes/package.nix
+++ b/pkgs/by-name/xc/xcodes/package.nix
@@ -23,7 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-TwPfASRU98rifyA/mINFfoY0MbbwmAh8JneVpJa38CA=";
   };
 
-  nativeBuildInputs = [ swift swiftpm makeWrapper ];
+  nativeBuildInputs = [
+    swift
+    swiftpm
+    makeWrapper
+  ];
 
   configurePhase = generated.configure;
 
@@ -47,7 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
       # unxip
       lgpl3Only
     ];
-    maintainers = with lib.maintainers; [ _0x120581f emilytrau ];
+    maintainers = with lib.maintainers; [
+      _0x120581f
+      emilytrau
+    ];
     platforms = lib.platforms.darwin;
   };
 })
