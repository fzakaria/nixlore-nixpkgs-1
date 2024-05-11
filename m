From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/49] deepin.dde-grand-search: fix build on aarch64-linux
Date: Sat, 11 May 2024 08:30:50 +0000
Message-ID: <310778.patch.4f1aacd85893@nixpkgs.nixlore.dev>
In-Reply-To: <310778@nixpkgs.nixlore.dev>
References: <310778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310778/commits/4f1aacd85893252150cb4be157c108bedc1dc503
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/core/dde-grand-search/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/deepin/core/dde-grand-search/default.nix b/pkgs/desktops/deepin/core/dde-grand-search/default.nix
index 0eb341204ad7..8b653004f27a 100644
--- a/pkgs/desktops/deepin/core/dde-grand-search/default.nix
+++ b/pkgs/desktops/deepin/core/dde-grand-search/default.nix
@@ -14,6 +14,7 @@
 , taglib
 , ffmpeg
 , ffmpegthumbnailer
+, pcre
 , dbus
 }:
 
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
     taglib
     ffmpeg
     ffmpegthumbnailer
+    pcre
   ];
 
   patches = [
