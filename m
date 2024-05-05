From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/php: remove obsolete parameters
Date: Sun, 05 May 2024 17:51:12 +0000
Message-ID: <309337.patch.4d2dad358df5@nixpkgs.nixlore.dev>
In-Reply-To: <309337@nixpkgs.nixlore.dev>
References: <309337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309337/commits/4d2dad358df590e20da10b9b13d863f8b2c279d7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/php/build-composer-project.nix    | 1 -
 pkgs/build-support/php/build-composer-repository.nix | 1 -
 pkgs/build-support/php/hooks/default.nix             | 1 -
 3 files changed, 3 deletions(-)

diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
index 4129c2715f68..b83734a02f02 100644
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
index 03ac2ac7d5f9..ec6c35b8a42c 100644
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
index 1bdc4d3e9280..4c0ba1b18801 100644
--- a/pkgs/build-support/php/hooks/default.nix
+++ b/pkgs/build-support/php/hooks/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   makeSetupHook,
-  diffutils,
   jq,
   writeShellApplication,
   moreutils,
