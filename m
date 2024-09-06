From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] SDL2: remove config
Date: Fri, 06 Sep 2024 12:40:13 +0000
Message-ID: <340077.patch.78cce13d5db9@nixpkgs.nixlore.dev>
In-Reply-To: <340077@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077/commits/78cce13d5db9868ac76a8105ba1214c51cadcd84
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
index 6afc081b9e1e..bf20b1fe78d9 100644
--- a/pkgs/by-name/sd/SDL2/package.nix
+++ b/pkgs/by-name/sd/SDL2/package.nix
@@ -2,7 +2,6 @@
   lib,
   alsa-lib,
   audiofile,
-  config,
   darwin,
   dbus,
   fetchFromGitHub,
@@ -42,7 +41,7 @@
   libdecorSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
   openglSupport ? libGLSupported,
   pipewireSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
-  pulseaudioSupport ? config.pulseaudio or stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
+  pulseaudioSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
   udevSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
   waylandSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid,
   withStatic ? stdenv.hostPlatform.isMinGW,
