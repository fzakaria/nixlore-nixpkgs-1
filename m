From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chore: format code with nixpkgs-fmt
Date: Tue, 20 Feb 2024 12:30:04 +0000
Message-ID: <290187.patch.a14146a212e7@nixpkgs.nixlore.dev>
In-Reply-To: <290187@nixpkgs.nixlore.dev>
References: <290187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290187/commits/a14146a212e7898a2bc6425b42f1387e36715cc2
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/byobu/default.nix | 33 ++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/misc/byobu/default.nix b/pkgs/tools/misc/byobu/default.nix
index 4fddbe4979ae..071a25316018 100644
--- a/pkgs/tools/misc/byobu/default.nix
+++ b/pkgs/tools/misc/byobu/default.nix
@@ -1,5 +1,16 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, python3, perl
-, textual-window-manager, gettext, vim, autoreconfHook, bc, screen }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeWrapper
+, python3
+, perl
+, textual-window-manager
+, gettext
+, vim
+, autoreconfHook
+, bc
+, screen
+}:
 let pythonEnv = python3.withPackages (ps: with ps; [ snack ]);
 in stdenv.mkDerivation rec {
   version = "6.12";
@@ -56,15 +67,15 @@ in stdenv.mkDerivation rec {
     homepage = "https://launchpad.net/byobu/";
     description = "Text-based window manager and terminal multiplexer";
 
-    longDescription =
-      ''Byobu is a GPLv3 open source text-based window manager and terminal multiplexer.
-        It was originally designed to provide elegant enhancements to the otherwise functional,
-        plain, practical GNU Screen, for the Ubuntu server distribution.
-        Byobu now includes an enhanced profiles, convenient keybindings,
-        configuration utilities, and toggle-able system status notifications for both
-        the GNU Screen window manager and the more modern Tmux terminal multiplexer,
-        and works on most Linux, BSD, and Mac distributions.
-      '';
+    longDescription = ''
+      Byobu is a GPLv3 open source text-based window manager and terminal multiplexer.
+      It was originally designed to provide elegant enhancements to the otherwise functional,
+      plain, practical GNU Screen, for the Ubuntu server distribution.
+      Byobu now includes an enhanced profiles, convenient keybindings,
+      configuration utilities, and toggle-able system status notifications for both
+      the GNU Screen window manager and the more modern Tmux terminal multiplexer,
+      and works on most Linux, BSD, and Mac distributions.
+    '';
 
     license = licenses.gpl3;
 
