From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] wezterm: sort inputs
Date: Sat, 04 Jan 2025 12:00:23 +0000
Message-ID: <370838.patch.cefbda9e4cdc@nixpkgs.nixlore.dev>
In-Reply-To: <370838@nixpkgs.nixlore.dev>
References: <370838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370838/commits/cefbda9e4cdc33950b9eba424d405ee791c6de34
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/wezterm/default.nix    | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index aa08edeb2bda..35827919f45d 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -1,30 +1,30 @@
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
+  fetchpatch2,
   fontconfig,
   installShellFiles,
-  openssl,
   libGL,
   libX11,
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
+  unstableGitUpdater,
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
-  fetchpatch2,
-  unstableGitUpdater,
 }:
 
 rustPlatform.buildRustPackage rec {
