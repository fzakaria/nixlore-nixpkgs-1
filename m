From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] xfce.xfce4-panel-profiles: 1.0.14 -> 1.0.15
Date: Sat, 28 Dec 2024 09:53:13 +0000
Message-ID: <368767.patch.3b5405bc79a8@nixpkgs.nixlore.dev>
In-Reply-To: <368767@nixpkgs.nixlore.dev>
References: <368767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368767/commits/3b5405bc79a8e0a3e397b9be299c1733119a1dce
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-panel-profiles/-/compare/xfce4-panel-profiles-1.0.14...xfce4-panel-profiles-1.0.15
---
 .../xfce/applications/xfce4-panel-profiles/default.nix      | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/xfce4-panel-profiles/default.nix b/pkgs/desktops/xfce/applications/xfce4-panel-profiles/default.nix
index b11057c5b566..32203b7a5d28 100644
--- a/pkgs/desktops/xfce/applications/xfce4-panel-profiles/default.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-panel-profiles/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitLab,
   gettext,
   gobject-introspection,
-  intltool,
   wrapGAppsHook3,
   glib,
   gtk3,
@@ -21,20 +20,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-panel-profiles";
-  version = "1.0.14";
+  version = "1.0.15";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "xfce4-panel-profiles";
     rev = "xfce4-panel-profiles-${finalAttrs.version}";
-    sha256 = "sha256-mGA70t2U4mqEbcrj/DDsPl++EKWyZ8YXzKzzVOrH5h8=";
+    sha256 = "sha256-UxXxj0lxJhaMv5cQoyz+glJiLwvIFfpPu27TCNDhoL0=";
   };
 
   nativeBuildInputs = [
     gettext
     gobject-introspection
-    intltool
     wrapGAppsHook3
   ];
 
