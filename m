From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] the-powder-toy: explicitly build against libGL and libX11
Date: Wed, 26 Mar 2025 12:43:54 +0000
Message-ID: <393386.patch.1f2b005a44d9@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386/commits/1f2b005a44d990e12fefea6abb0248bfa2563c74
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/the-powder-toy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/th/the-powder-toy/package.nix b/pkgs/by-name/th/the-powder-toy/package.nix
index b0791b66ccb5..5e752571669e 100644
--- a/pkgs/by-name/th/the-powder-toy/package.nix
+++ b/pkgs/by-name/th/the-powder-toy/package.nix
@@ -8,6 +8,7 @@
   jsoncpp,
   lib,
   libpng,
+  libX11,
   lua,
   luajit,
   meson,
@@ -42,6 +43,7 @@ stdenv.mkDerivation rec {
     fftwFloat
     jsoncpp
     libpng
+    libX11
     lua
     luajit
     SDL2
