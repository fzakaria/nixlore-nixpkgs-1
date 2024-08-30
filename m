From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] keeweb: fix runtime crash
Date: Fri, 30 Aug 2024 20:42:02 +0000
Message-ID: <338469.patch.b4b5c236dc8e@nixpkgs.nixlore.dev>
In-Reply-To: <338469@nixpkgs.nixlore.dev>
References: <338469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338469/commits/b4b5c236dc8eefb49cfafca8aaf2c25078dbaa35
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keeweb/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ke/keeweb/package.nix b/pkgs/by-name/ke/keeweb/package.nix
index c24f859a3c17..3e3171032ba4 100644
--- a/pkgs/by-name/ke/keeweb/package.nix
+++ b/pkgs/by-name/ke/keeweb/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  libGL,
   stdenv,
   fetchurl,
   undmg,
@@ -47,6 +48,7 @@ let
     alsa-lib
     at-spi2-atk
     gdk-pixbuf
+    libGL
     nss
     udev
     xorg.libX11
