From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcdemu: fix tray icon on wayland
Date: Mon, 09 Jun 2025 05:19:26 +0000
Message-ID: <415194.patch.15392a876016@nixpkgs.nixlore.dev>
In-Reply-To: <415194@nixpkgs.nixlore.dev>
References: <415194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415194/commits/15392a876016dc4e6045d4aca043b15ba403fde7
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/cdemu/gui.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/emulators/cdemu/gui.nix b/pkgs/applications/emulators/cdemu/gui.nix
index 779f21ac2f20..90523e12ead6 100644
--- a/pkgs/applications/emulators/cdemu/gui.nix
+++ b/pkgs/applications/emulators/cdemu/gui.nix
@@ -9,6 +9,7 @@
   intltool,
   adwaita-icon-theme,
   gdk-pixbuf,
+  libappindicator-gtk3,
 }:
 python3Packages.buildPythonApplication {
 
@@ -35,6 +36,7 @@ python3Packages.buildPythonApplication {
     libnotify
     adwaita-icon-theme
     gdk-pixbuf
+    libappindicator-gtk3
   ];
   propagatedBuildInputs = with python3Packages; [ pygobject3 ];
 
