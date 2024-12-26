From: "r6t" <git@r6t.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cht-sh: formatting
Date: Thu, 26 Dec 2024 20:27:08 +0000
Message-ID: <368406.patch.07ade871ae19@nixpkgs.nixlore.dev>
In-Reply-To: <368406@nixpkgs.nixlore.dev>
References: <368406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368406/commits/07ade871ae199a64838fd0e94ac44f660f0250c0
X-GitHub-Login: r6t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cht-sh/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ch/cht-sh/package.nix b/pkgs/by-name/ch/cht-sh/package.nix
index 12be770716b0..71f091abf18a 100644
--- a/pkgs/by-name/ch/cht-sh/package.nix
+++ b/pkgs/by-name/ch/cht-sh/package.nix
@@ -1,13 +1,13 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, unstableGitUpdater
-, makeWrapper
-, curl
-, ncurses
-, rlwrap
-, xsel
-,
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  makeWrapper,
+  curl,
+  ncurses,
+  rlwrap,
+  xsel,
 }:
 
 stdenv.mkDerivation {
