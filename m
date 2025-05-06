From: "langsjo" <roylangsjo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gbar: unstable-2023-09-21 -> unstable-2024-12-17
Date: Tue, 06 May 2025 20:18:51 +0000
Message-ID: <404740.patch.ac366bea7cf7@nixpkgs.nixlore.dev>
In-Reply-To: <404740@nixpkgs.nixlore.dev>
References: <404740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404740/commits/ac366bea7cf754ea9c9f1bfefc0b1fb1fcf8dcc0
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gb/gbar/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gb/gbar/package.nix b/pkgs/by-name/gb/gbar/package.nix
index 3da832484074..fd334d6a6c61 100644
--- a/pkgs/by-name/gb/gbar/package.nix
+++ b/pkgs/by-name/gb/gbar/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   libdbusmenu-gtk3,
   gtk-layer-shell,
-  stb,
+  libsass,
   wayland-protocols,
   wayland-scanner,
   bluez,
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation {
   pname = "gbar";
-  version = "unstable-2023-09-21";
+  version = "unstable-2024-12-17";
 
   src = fetchFromGitHub {
     owner = "scorpion-26";
     repo = "gBar";
-    rev = "96485f408efe411f281fa27dceb6d86399ec7804";
-    hash = "sha256-4zPvo0JBQOV1qn2X2iI8/JWYEQjFf9sDEICIWSCeaWk=";
+    rev = "03bedc7471add061fb15e0ca1c9d2f729b8c5d7b";
+    hash = "sha256-4OfcG1DcqemLrK5D75S1x25g9K0k2+eEUQUXgYEYBf8=";
     fetchSubmodules = true;
   };
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     gtk3
     gtk-layer-shell
     libpulseaudio
-    stb
+    libsass
     libdbusmenu-gtk3
   ];
 
