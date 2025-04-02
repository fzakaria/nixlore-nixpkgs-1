From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/28] vengi-tools: add missing libX11
Date: Wed, 02 Apr 2025 14:20:10 +0000
Message-ID: <395499.patch.e95ffdd79f0b@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/e95ffdd79f0bcd89eb79a4878a4a3092e58c64de
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/vengi-tools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/vengi-tools/default.nix b/pkgs/applications/graphics/vengi-tools/default.nix
index e0ca7b306f4e..4457c9b88c79 100644
--- a/pkgs/applications/graphics/vengi-tools/default.nix
+++ b/pkgs/applications/graphics/vengi-tools/default.nix
@@ -20,6 +20,7 @@
   libjpeg,
   libuuid,
   libuv,
+  libX11,
   lua5_4,
   lzfse,
   opencl-headers,
@@ -68,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
       lua5_4
       lzfse
       SDL2
+      libX11
       SDL2_mixer
     ]
     ++ lib.optional stdenv.hostPlatform.isLinux wayland-protocols
