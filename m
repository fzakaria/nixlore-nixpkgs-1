From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wezterm: sort inputs
Date: Thu, 02 Jan 2025 20:10:22 +0000
Message-ID: <370353.patch.306cf783ecb3@nixpkgs.nixlore.dev>
In-Reply-To: <370353@nixpkgs.nixlore.dev>
References: <370353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370353/commits/306cf783ecb33a2bab1bc04ef553aa82a32d5173
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/wezterm/default.nix    | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index e2c81bdcafab..36f1cd00006c 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -1,31 +1,31 @@
 {
-  stdenv,
-  rustPlatform,
   lib,
+  stdenv,
   fetchFromGitHub,
-  ncurses,
-  perl,
-  pkg-config,
-  python3,
   fontconfig,
+  freetype,
+  harfbuzz,
   installShellFiles,
-  openssl,
   libGL,
   libX11,
+  libpng,
   libxcb,
   libxkbcommon,
+  ncurses,
+  nixosTests,
+  openssl,
+  perl,
+  pkg-config,
+  python3,
+  runCommand,
+  rustPlatform,
+  vulkan-loader,
+  wayland,
   xcbutil,
   xcbutilimage,
   xcbutilkeysyms,
   xcbutilwm,
-  wayland,
   zlib,
-  nixosTests,
-  runCommand,
-  vulkan-loader,
-  freetype,
-  libpng,
-  harfbuzz,
 }:
 
 rustPlatform.buildRustPackage rec {
