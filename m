From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlock: remove unneeded dependencies from build
Date: Tue, 27 Feb 2024 13:36:14 +0000
Message-ID: <291842.patch.ab4e1a56a33d@nixpkgs.nixlore.dev>
In-Reply-To: <291842@nixpkgs.nixlore.dev>
References: <291842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291842/commits/ab4e1a56a33d6c984a731155202f4919b24dfa91
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlock/package.nix | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
index 29d34b8ad83a..5872e860474c 100644
--- a/pkgs/by-name/hy/hyprlock/package.nix
+++ b/pkgs/by-name/hy/hyprlock/package.nix
@@ -14,16 +14,6 @@
 , libdrm
 , mesa
 , nix-update-script
-, expat
-, libXdmcp
-, pcre2
-, util-linux
-, libselinux
-, libsepol
-, pcre
-, fribidi
-, libthai
-, libdatrie
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -46,23 +36,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     cairo
-    expat
-    fribidi
     hyprlang
-    libdatrie
     libdrm
     libGL
-    libselinux
-    libsepol
-    libthai
-    libXdmcp
     libxkbcommon
     mesa
     pam
     pango
-    pcre
-    pcre2
-    util-linux
     wayland
     wayland-protocols
   ];
