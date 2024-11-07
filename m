From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] performous: reformat
Date: Thu, 07 Nov 2024 03:06:43 +0000
Message-ID: <354129.patch.d74b818ad031@nixpkgs.nixlore.dev>
In-Reply-To: <354129@nixpkgs.nixlore.dev>
References: <354129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354129/commits/d74b818ad0310c763bc6e30532e8f80ebbf9dd33
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/performous/package.nix | 43 +++++++++++++-------------
 1 file changed, 22 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/pe/performous/package.nix b/pkgs/by-name/pe/performous/package.nix
index 20a40922544e..50d33f01d867 100644
--- a/pkgs/by-name/pe/performous/package.nix
+++ b/pkgs/by-name/pe/performous/package.nix
@@ -1,24 +1,25 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, SDL2
-, aubio
-, boost
-, cmake
-, ffmpeg
-, fmt
-, gettext
-, glew
-, glibmm
-, glm
-, icu
-, libepoxy
-, librsvg
-, libxmlxx
-, nlohmann_json
-, pango
-, pkg-config
-, portaudio
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  SDL2,
+  aubio,
+  boost,
+  cmake,
+  ffmpeg,
+  fmt,
+  gettext,
+  glew,
+  glibmm,
+  glm,
+  icu,
+  libepoxy,
+  librsvg,
+  libxmlxx,
+  nlohmann_json,
+  pango,
+  pkg-config,
+  portaudio,
 }:
 
 stdenv.mkDerivation rec {
