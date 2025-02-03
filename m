From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xfce.xfce4-panel: 4.20.0 -> 4.20.3
Date: Mon, 03 Feb 2025 08:21:29 +0000
Message-ID: <379051.patch.b733c650bd2b@nixpkgs.nixlore.dev>
In-Reply-To: <379051@nixpkgs.nixlore.dev>
References: <379051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379051/commits/b733c650bd2b41120b7d820ce8b61affacecc321
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/xfce4-panel/-/compare/xfce4-panel-4.20.0...xfce4-panel-4.20.3
---
 pkgs/desktops/xfce/core/xfce4-panel/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-panel/default.nix b/pkgs/desktops/xfce/core/xfce4-panel/default.nix
index e3680e2da761..6c924b068441 100644
--- a/pkgs/desktops/xfce/core/xfce4-panel/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-panel/default.nix
@@ -11,7 +11,6 @@
 , libxfce4ui
 , libxfce4util
 , libxfce4windowing
-, perl
 , tzdata
 , vala
 , wayland
@@ -21,13 +20,12 @@
 mkXfceDerivation {
   category = "xfce";
   pname = "xfce4-panel";
-  version = "4.20.0";
+  version = "4.20.3";
 
-  sha256 = "sha256-oB7mlU7RZtRuCQAKgv5I7ZRRu703Za7Ki9+AkHSELRE=";
+  sha256 = "sha256-tLWjU0M7tuE+qqDwaE1CtnOjDiPWno8Mf7hhxYxbvjo=";
 
   nativeBuildInputs = [
     gobject-introspection
-    perl
     vala
   ];
 
