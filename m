From: "Malzoro" <bitbunny@skiff.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] package modifications
Date: Fri, 26 Jul 2024 08:49:29 +0000
Message-ID: <330121.patch.f287befdb2c9@nixpkgs.nixlore.dev>
In-Reply-To: <330121@nixpkgs.nixlore.dev>
References: <330121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330121/commits/f287befdb2c938c652df513051b560f902c47ad3
X-GitHub-Login: algoatson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shellstorm-qt/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/sh/shellstorm-qt/package.nix b/pkgs/by-name/sh/shellstorm-qt/package.nix
index 24910ed87877..a54f37935fe4 100644
--- a/pkgs/by-name/sh/shellstorm-qt/package.nix
+++ b/pkgs/by-name/sh/shellstorm-qt/package.nix
@@ -1,8 +1,3 @@
-# { pkgs ? import <nixpkgs> { }, stdenv ? pkgs.stdenv, qtbase ? pkgs.qt6.qtbase
-# , full ? pkgs.qt6.full, cmake ? pkgs.cmake
-# , wrapQtAppsHook ? pkgs.qt6.wrapQtAppsHook
-# , fetchFromGitHub ? pkgs.fetchFromGitHub }:
-
 { stdenv, fetchFromGitHub, cmake, qt6 }:
 
 stdenv.mkDerivation {
