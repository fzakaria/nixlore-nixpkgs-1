From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] hyprpicker: drop unused dependencies
Date: Sun, 06 Oct 2024 16:56:17 +0000
Message-ID: <346906.patch.acb4f3cbb355@nixpkgs.nixlore.dev>
In-Reply-To: <346906@nixpkgs.nixlore.dev>
References: <346906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346906/commits/acb4f3cbb35563a90435fc2ba13a50732b3062dd
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprpicker/default.nix                | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix b/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix
index f7e2e5329ef1..7487a2131ec5 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix
@@ -4,19 +4,11 @@
   fetchFromGitHub,
   pkg-config,
   cmake,
-  ninja,
   cairo,
-  fribidi,
   libGL,
-  libdatrie,
   libjpeg,
-  libselinux,
-  libsepol,
-  libthai,
   libxkbcommon,
   pango,
-  pcre,
-  util-linux,
   wayland,
   wayland-protocols,
   wayland-scanner,
@@ -38,27 +30,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    ninja
     pkg-config
   ];
 
   buildInputs = [
     cairo
-    fribidi
     libGL
-    libdatrie
     libjpeg
-    libselinux
-    libsepol
-    libthai
     libxkbcommon
     pango
-    pcre
     wayland
     wayland-protocols
     wayland-scanner
     libXdmcp
-    util-linux
   ];
 
   postInstall = ''
