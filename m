From: =?utf-8?q?AsPulse_/_=E3=81=82=E3=81=99=E3=81=B1=E3=82=8B?= <contact@aspulse.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivaldi: support gtk4
Date: Sat, 24 Feb 2024 01:47:28 +0000
Message-ID: <291033.patch.e50256c99c42@nixpkgs.nixlore.dev>
In-Reply-To: <291033@nixpkgs.nixlore.dev>
References: <291033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291033/commits/e50256c99c4264edbba5a2ec41fd91d59152623c
X-GitHub-Login: AsPulse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/vivaldi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
index 4995a5b9340e..93eabef2e034 100644
--- a/pkgs/applications/networking/browsers/vivaldi/default.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/default.nix
@@ -4,7 +4,7 @@
 , freetype, fontconfig, libXft, libXrender, libxcb, expat
 , libuuid
 , libxml2
-, glib, gtk3, pango, gdk-pixbuf, cairo, atk, at-spi2-atk, at-spi2-core
+, glib, gtk3, gtk4, pango, gdk-pixbuf, cairo, atk, at-spi2-atk, at-spi2-core
 , qt5
 , libdrm, mesa
 , vulkan-loader
@@ -51,7 +51,7 @@ in stdenv.mkDerivation rec {
   buildInputs = [
     stdenv.cc.cc stdenv.cc.libc zlib libX11 libXt libXext libSM libICE libxcb libxkbcommon libxshmfence
     libXi libXft libXcursor libXfixes libXScrnSaver libXcomposite libXdamage libXtst libXrandr
-    atk at-spi2-atk at-spi2-core alsa-lib dbus cups gtk3 gdk-pixbuf libexif ffmpeg systemd libva
+    atk at-spi2-atk at-spi2-core alsa-lib dbus cups gtk3 gtk4 gdk-pixbuf libexif ffmpeg systemd libva
     qt5.qtbase
     freetype fontconfig libXrender libuuid expat glib nss nspr libGL
     libxml2 pango cairo
