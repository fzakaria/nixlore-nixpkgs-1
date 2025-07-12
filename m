From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labwc: 0.8.4 -> 0.9.0
Date: Sat, 12 Jul 2025 14:56:47 +0000
Message-ID: <424620.patch.64dc849bcc4d@nixpkgs.nixlore.dev>
In-Reply-To: <424620@nixpkgs.nixlore.dev>
References: <424620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424620/commits/64dc849bcc4dae8c79db2b2908ad407284d42bed
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/labwc/labwc/compare/refs/tags/0.8.4...refs/tags/0.9.0

Changelog: https://github.com/labwc/labwc/blob/master/NEWS.md
---
 pkgs/by-name/la/labwc/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/la/labwc/package.nix b/pkgs/by-name/la/labwc/package.nix
index 596e8245b179..3d1cbea4f1c2 100644
--- a/pkgs/by-name/la/labwc/package.nix
+++ b/pkgs/by-name/la/labwc/package.nix
@@ -22,20 +22,20 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
-  wlroots_0_18,
+  wlroots_0_19,
   xcbutilwm,
   xwayland,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "labwc";
-  version = "0.8.4";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "labwc";
     repo = "labwc";
     tag = finalAttrs.version;
-    hash = "sha256-JeEw1xKwgsTMllZXvNaXXdgmZnmIFUyG/cJ14QFQf/E=";
+    hash = "sha256-7PgRbOSxU7v49dcTuke7V/Xa42baw79iMvfnCOYx4qU=";
   };
 
   outputs = [
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     pango
     wayland
     wayland-protocols
-    wlroots_0_18
+    wlroots_0_19
     xcbutilwm
     xwayland
   ];
