From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] xfce.thunar-archive-plugin: 0.5.2 -> 0.5.3
Date: Tue, 31 Dec 2024 14:49:54 +0000
Message-ID: <369692.patch.2417a5e2b5ea@nixpkgs.nixlore.dev>
In-Reply-To: <369692@nixpkgs.nixlore.dev>
References: <369692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369692/commits/2417a5e2b5eac5d6575add01fe974de4d2681c48
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/thunar-plugins/thunar-archive-plugin/-/compare/thunar-archive-plugin-0.5.2...thunar-archive-plugin-0.5.3
---
 pkgs/desktops/xfce/thunar-plugins/archive/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/xfce/thunar-plugins/archive/default.nix b/pkgs/desktops/xfce/thunar-plugins/archive/default.nix
index bdcca89a918e..93340bdb623e 100644
--- a/pkgs/desktops/xfce/thunar-plugins/archive/default.nix
+++ b/pkgs/desktops/xfce/thunar-plugins/archive/default.nix
@@ -5,20 +5,18 @@
   thunar,
   exo,
   libxfce4util,
-  intltool,
   gettext,
 }:
 
 mkXfceDerivation {
   category = "thunar-plugins";
   pname = "thunar-archive-plugin";
-  version = "0.5.2";
+  version = "0.5.3";
   odd-unstable = false;
 
-  sha256 = "sha256-vbuFosj2qxDus7vu9WfRiFpLwnTRnmLVGCDa0tNQecU=";
+  sha256 = "sha256-9EjEQml/Xdj/jCtC4ZuGdmpeNnOqUWJOqoVzLuxzG6s=";
 
   nativeBuildInputs = [
-    intltool
     gettext
   ];
 
