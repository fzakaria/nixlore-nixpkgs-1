From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland-qtutils: add hyprland-qt-support build input
Date: Wed, 29 Jan 2025 11:38:11 +0000
Message-ID: <377735.patch.9f62b69d8b25@nixpkgs.nixlore.dev>
In-Reply-To: <377735@nixpkgs.nixlore.dev>
References: <377735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377735/commits/9f62b69d8b25ce8969c4ff3e6e73f42e2d8a2678
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland-qtutils/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hy/hyprland-qtutils/package.nix b/pkgs/by-name/hy/hyprland-qtutils/package.nix
index ced4e5e829aa..96eab20a79bb 100644
--- a/pkgs/by-name/hy/hyprland-qtutils/package.nix
+++ b/pkgs/by-name/hy/hyprland-qtutils/package.nix
@@ -5,6 +5,7 @@
   cmake,
   pkg-config,
   hyprutils,
+  hyprland-qt-support,
   pciutils,
   qt6,
 }:
@@ -30,6 +31,7 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     hyprutils
+    hyprland-qt-support
     qt6.qtbase
     qt6.qtsvg
     qt6.qtwayland
