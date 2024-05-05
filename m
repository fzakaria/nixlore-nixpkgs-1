From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/php: remove obsolete parameters
Date: Sun, 05 May 2024 17:59:44 +0000
Message-ID: <309340.patch.409d05ae89f0@nixpkgs.nixlore.dev>
In-Reply-To: <309340@nixpkgs.nixlore.dev>
References: <309340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309340/commits/409d05ae89f0f08dd672f2e5d2eeae0d99a71d1f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d2dad358df590e20da10b9b13d863f8b2c279d7)
---
 .../build-support/php/build-composer-project.nix |  1 -
 .../php/build-composer-repository.nix            |  1 -
 pkgs/build-support/php/hooks/default.nix         | 16 ++++++++--------
 3 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
index aedeb7c19100..dfc191cc5815 100644
--- a/pkgs/build-support/php/build-composer-project.nix
+++ b/pkgs/build-support/php/build-composer-project.nix
@@ -3,7 +3,6 @@
   stdenvNoCC,
   lib,
   php,
-  fetchFromGitHub,
 }:
 
 let
diff --git a/pkgs/build-support/php/build-composer-repository.nix b/pkgs/build-support/php/build-composer-repository.nix
index 38e8510629d7..85caca614c27 100644
--- a/pkgs/build-support/php/build-composer-repository.nix
+++ b/pkgs/build-support/php/build-composer-repository.nix
@@ -2,7 +2,6 @@
   callPackage,
   stdenvNoCC,
   lib,
-  fetchFromGitHub,
   php,
 }:
 
diff --git a/pkgs/build-support/php/hooks/default.nix b/pkgs/build-support/php/hooks/default.nix
index ca96b1056db9..e658ccbcaafc 100644
--- a/pkgs/build-support/php/hooks/default.nix
+++ b/pkgs/build-support/php/hooks/default.nix
@@ -1,11 +1,11 @@
-{ lib
-, makeSetupHook
-, diffutils
-, jq
-, writeShellApplication
-, moreutils
-, cacert
-, buildPackages
+{
+  lib,
+  makeSetupHook,
+  jq,
+  writeShellApplication,
+  moreutils,
+  cacert,
+  buildPackages,
 }:
 
 let
