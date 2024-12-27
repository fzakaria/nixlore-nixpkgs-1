From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] xfce.xfce4-mpc-plugin: 0.5.3 -> 0.5.5
Date: Fri, 27 Dec 2024 14:12:47 +0000
Message-ID: <368555.patch.365d9b9b0900@nixpkgs.nixlore.dev>
In-Reply-To: <368555@nixpkgs.nixlore.dev>
References: <368555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368555/commits/365d9b9b0900f68d405962d96ab719665b831659
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-mpc-plugin/-/compare/xfce4-mpc-plugin-0.5.3...xfce4-mpc-plugin-0.5.5
---
 .../xfce/panel-plugins/xfce4-mpc-plugin/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-mpc-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-mpc-plugin/default.nix
index e46b06be6ac4..163aa063a850 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-mpc-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-mpc-plugin/default.nix
@@ -2,8 +2,8 @@
   lib,
   stdenv,
   fetchurl,
+  gettext,
   pkg-config,
-  intltool,
   libxfce4util,
   xfce4-panel,
   libxfce4ui,
@@ -18,16 +18,16 @@ in
 
 stdenv.mkDerivation rec {
   pname = "xfce4-mpc-plugin";
-  version = "0.5.3";
+  version = "0.5.5";
 
   src = fetchurl {
     url = "mirror://xfce/src/${category}/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-BGf7TRrNmC08PguJy0EBmUaFBST/Ge0PZYqNVse3Zk0=";
+    sha256 = "sha256-TOfXdmeiY+6ZFsDKsqczsX471lcFzU7VzsPL3m5ymM8=";
   };
 
   nativeBuildInputs = [
+    gettext
     pkg-config
-    intltool
   ];
 
   buildInputs = [
