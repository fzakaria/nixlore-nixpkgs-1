From: =?utf-8?q?Ond=C5=99ej_Kvapil?= <git@viluon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] craftos-pc: add missing dependency
Date: Sun, 25 May 2025 20:35:37 +0000
Message-ID: <410919.patch.9612a687810f@nixpkgs.nixlore.dev>
In-Reply-To: <410919@nixpkgs.nixlore.dev>
References: <410919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410919/commits/9612a687810f32ec3457f6106f773a150e2a30c9
X-GitHub-Login: viluon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/craftos-pc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cr/craftos-pc/package.nix b/pkgs/by-name/cr/craftos-pc/package.nix
index 24ea3494efcf..dd30359091d1 100644
--- a/pkgs/by-name/cr/craftos-pc/package.nix
+++ b/pkgs/by-name/cr/craftos-pc/package.nix
@@ -13,6 +13,7 @@
   libpng,
   pngpp,
   libwebp,
+  libX11,
 }:
 
 let
@@ -55,6 +56,7 @@ stdenv.mkDerivation rec {
     libpng
     pngpp
     libwebp
+    libX11
   ];
   strictDeps = true;
 
