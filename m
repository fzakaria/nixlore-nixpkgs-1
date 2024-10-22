From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprlock: 0.4.1 -> 0.5.0
Date: Tue, 22 Oct 2024 02:26:38 +0000
Message-ID: <350391.patch.ab7182d069c9@nixpkgs.nixlore.dev>
In-Reply-To: <350391@nixpkgs.nixlore.dev>
References: <350391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350391/commits/ab7182d069c999fc8800f893dc639d72502dc543
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hyprwm/hyprlock/compare/v0.4.1...v0.5.0
Changelog: https://github.com/hyprwm/hyprlock/releases/tag/v0.5.0
---
 pkgs/by-name/hy/hyprlock/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
index ac691786cd1f..7a744ea14456 100644
--- a/pkgs/by-name/hy/hyprlock/package.nix
+++ b/pkgs/by-name/hy/hyprlock/package.nix
@@ -9,6 +9,8 @@
   hyprlang,
   hyprutils,
   pam,
+  sdbus-cpp_2,
+  systemdLibs,
   wayland,
   wayland-protocols,
   wayland-scanner,
@@ -24,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hyprlock";
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprlock";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-w+AyYuqlZ/uWEimiptlHjtDFECm/JlUOD2ciCw8/+/8=";
+    hash = "sha256-sUIsjWpZLplSJXWyJcDZdvDweksXLH5r9GSkwg0kgBw=";
   };
 
   strictDeps = true;
@@ -54,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
     mesa
     pam
     pango
+    sdbus-cpp_2
+    systemdLibs
     wayland
     wayland-protocols
   ];
