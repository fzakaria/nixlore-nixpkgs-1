From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] build-support/php: remove obsolete parameters
Date: Sun, 05 May 2024 16:47:33 +0000
Message-ID: <309314.patch.6ca2dfeaec7e@nixpkgs.nixlore.dev>
In-Reply-To: <309314@nixpkgs.nixlore.dev>
References: <309314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309314/commits/6ca2dfeaec7e8ccb6bb6261a49aa35cd3b09f378
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/php/build-composer-project.nix    | 3 ---
 pkgs/build-support/php/build-composer-repository.nix | 1 -
 2 files changed, 4 deletions(-)

diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
index 5a21eda03544..92d9cf9f633f 100644
--- a/pkgs/build-support/php/build-composer-project.nix
+++ b/pkgs/build-support/php/build-composer-project.nix
@@ -2,11 +2,8 @@
   callPackage,
   stdenvNoCC,
   lib,
-  writeTextDir,
   php,
-  makeBinaryWrapper,
   fetchFromGitHub,
-  fetchurl,
 }:
 
 let
diff --git a/pkgs/build-support/php/build-composer-repository.nix b/pkgs/build-support/php/build-composer-repository.nix
index a5b02fd95e04..6edaf513bad0 100644
--- a/pkgs/build-support/php/build-composer-repository.nix
+++ b/pkgs/build-support/php/build-composer-repository.nix
@@ -2,7 +2,6 @@
   callPackage,
   stdenvNoCC,
   lib,
-  writeTextDir,
   fetchFromGitHub,
   php,
 }:
