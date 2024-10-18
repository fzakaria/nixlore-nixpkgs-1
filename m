From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.deepin-music: pin ffmpeg 6
Date: Fri, 18 Oct 2024 07:40:41 +0000
Message-ID: <349474.patch.69ea6dbe940c@nixpkgs.nixlore.dev>
In-Reply-To: <349474@nixpkgs.nixlore.dev>
References: <349474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349474/commits/69ea6dbe940c3da4a307b6d57cda5a2df099cf41
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/apps/deepin-music/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/deepin/apps/deepin-music/default.nix b/pkgs/desktops/deepin/apps/deepin-music/default.nix
index 9013306af657..95cd7cf4664d 100644
--- a/pkgs/desktops/deepin/apps/deepin-music/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-music/default.nix
@@ -9,7 +9,7 @@
   qt6integration,
   qt6platform-plugins,
   qt6mpris,
-  ffmpeg,
+  ffmpeg_6,
   libvlc,
   qt6Packages,
   taglib,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
       qt6Packages.qtbase
       qt6Packages.qt5compat
       qt6Packages.qtmultimedia
-      ffmpeg
+      ffmpeg_6
       libvlc
       taglib
       SDL2
