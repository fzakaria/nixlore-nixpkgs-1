From: "maskudo" <manujkarki101@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chore: formatting and styling
Date: Mon, 10 Feb 2025 10:40:45 +0000
Message-ID: <380863.patch.ac5ce4015a32@nixpkgs.nixlore.dev>
In-Reply-To: <380863@nixpkgs.nixlore.dev>
References: <380863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380863/commits/ac5ce4015a329252c5fdaed3386c6c8a0c9c173b
X-GitHub-Login: maskudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iw/iwe/package.nix | 10 +++++-----
 pkgs/top-level/all-packages.nix |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/iw/iwe/package.nix b/pkgs/by-name/iw/iwe/package.nix
index 3c7306a1a8be..17e6e561fe3f 100644
--- a/pkgs/by-name/iw/iwe/package.nix
+++ b/pkgs/by-name/iw/iwe/package.nix
@@ -1,8 +1,8 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, installShellFiles
-,
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "iwe";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55d7e370803a..37de461c100e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13979,7 +13979,7 @@ with pkgs;
 
   ir.lv2 = callPackage ../applications/audio/ir.lv2 { };
 
-  iwe = callPackage ../by-name/iw/iwe/package.nix {};
+  iwe = callPackage ./../by-name/iw/iwe/package.nix { /* ... */ };
 
   jabcode = callPackage ../development/libraries/jabcode { };
 
