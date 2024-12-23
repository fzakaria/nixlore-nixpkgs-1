From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mesa-demos: mesa -> libgbm
Date: Mon, 23 Dec 2024 15:54:13 +0000
Message-ID: <367674.patch.f36e2fdd548b@nixpkgs.nixlore.dev>
In-Reply-To: <367674@nixpkgs.nixlore.dev>
References: <367674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367674/commits/f36e2fdd548b90fe03f7992535a5f53c891609a7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mesa-demos/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mesa-demos/package.nix b/pkgs/by-name/me/mesa-demos/package.nix
index d26fbe799dd5..362d98b0bffa 100644
--- a/pkgs/by-name/me/mesa-demos/package.nix
+++ b/pkgs/by-name/me/mesa-demos/package.nix
@@ -7,6 +7,7 @@
   libGLU,
   libX11,
   libXext,
+  libgbm,
   mesa,
   meson,
   ninja,
@@ -47,7 +48,7 @@ stdenv.mkDerivation rec {
     libXext
     libGL
     libGLU
-    mesa
+    libgbm
     wayland
     wayland-protocols
     vulkan-loader
