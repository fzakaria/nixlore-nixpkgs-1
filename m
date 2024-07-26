From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/30] deepin.deepin-system-monitor: 6.0.13 -> 6.0.23
Date: Fri, 26 Jul 2024 14:23:51 +0000
Message-ID: <330182.patch.2bbba938cdec@nixpkgs.nixlore.dev>
In-Reply-To: <330182@nixpkgs.nixlore.dev>
References: <330182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330182/commits/2bbba938cdec672e8523fd9335347975b6607eb4
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix b/pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix
index d4aebc807fb4..5653aa9e147e 100644
--- a/pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix
@@ -15,6 +15,7 @@
 , dde-qt-dbus-factory
 , dde-dock
 , gsettings-qt
+, polkit-qt
 , procps
 , libpcap
 , libnl
@@ -27,13 +28,13 @@
 
 stdenv.mkDerivation rec {
   pname = "deepin-system-monitor";
-  version = "6.0.13";
+  version = "6.0.23";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    hash = "sha256-QwZPvEOYypSmbe3deqLRsI3VL/CgVc+Ql3JlsMZ9MqY=";
+    hash = "sha256-LcXc8yI81YslVjof74TvOm6eWiN4UaHgUFU+HSCNZxQ=";
   };
 
   postPatch = ''
@@ -73,6 +74,7 @@ stdenv.mkDerivation rec {
     dde-qt-dbus-factory
     dde-dock
     gsettings-qt
+    polkit-qt
     procps
     libpcap
     libnl
