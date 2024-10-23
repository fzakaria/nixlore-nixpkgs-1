From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypridle: 0.1.3 -> 0.1.4
Date: Wed, 23 Oct 2024 00:23:07 +0000
Message-ID: <350588.patch.3b0e545b7b26@nixpkgs.nixlore.dev>
In-Reply-To: <350588@nixpkgs.nixlore.dev>
References: <350588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350588/commits/3b0e545b7b26762bf880ce142e3abc4fe407ab09
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hyprwm/hypridle/compare/v0.1.3...v0.1.4
Changelog: https://github.com/hyprwm/hypridle/releases/tag/v0.1.4
---
 pkgs/by-name/hy/hypridle/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hy/hypridle/package.nix b/pkgs/by-name/hy/hypridle/package.nix
index 9c7799fa9dc7..1c0a2225ef86 100644
--- a/pkgs/by-name/hy/hypridle/package.nix
+++ b/pkgs/by-name/hy/hypridle/package.nix
@@ -9,19 +9,19 @@
   wayland-protocols,
   wayland-scanner,
   hyprlang,
-  sdbus-cpp,
+  sdbus-cpp_2,
   systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hypridle";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hypridle";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-4EgQyprji92cmhGaQQsw6eN6cmEkQKs0+MeD7YLgHlg=";
+    hash = "sha256-20a3pg94dyLFflbBIN+EYJ04nWfWldTfd2YmB/rcrqY=";
   };
 
   nativeBuildInputs = [
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     hyprlang
     hyprutils
-    sdbus-cpp
+    sdbus-cpp_2
     systemd
     wayland
     wayland-protocols
