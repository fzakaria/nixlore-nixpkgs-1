From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/28] super-tux-kart: add missing libX11
Date: Wed, 02 Apr 2025 14:20:35 +0000
Message-ID: <395499.patch.80f26ccec172@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/80f26ccec172ed3347e2a11a6a0f6d6a37e14fc9
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/super-tux-kart/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
index 31aaf3a5f46b..d7a1294b3d51 100644
--- a/pkgs/games/super-tux-kart/default.nix
+++ b/pkgs/games/super-tux-kart/default.nix
@@ -16,6 +16,7 @@
   freetype,
   libjpeg,
   libpng,
+  libX11,
   harfbuzz,
   mcpp,
   wiiuse,
@@ -106,6 +107,7 @@ stdenv.mkDerivation rec {
       curl
       libjpeg
       libpng
+      libX11
       harfbuzz
       mcpp
       wiiuse
