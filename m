From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/28] exult: add missing libX11
Date: Wed, 02 Apr 2025 14:20:32 +0000
Message-ID: <395499.patch.cf0491511d9d@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/cf0491511d9dd78dd1cc8cc26f8f3d1e887d7750
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/exult/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/exult/default.nix b/pkgs/games/exult/default.nix
index 4f26dbed108a..a672be370e69 100644
--- a/pkgs/games/exult/default.nix
+++ b/pkgs/games/exult/default.nix
@@ -10,6 +10,7 @@
   libogg,
   libtool,
   libvorbis,
+  libX11,
   pkg-config,
   zlib,
   enableTools ? false,
@@ -48,6 +49,7 @@ stdenv.mkDerivation rec {
       SDL2
       libogg
       libvorbis
+      libX11
       zlib
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
