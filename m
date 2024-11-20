From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cargo-pgrx_0_12_0_alpha_1: remove
Date: Wed, 20 Nov 2024 21:45:27 +0000
Message-ID: <357677.patch.b468a08276b1@nixpkgs.nixlore.dev>
In-Reply-To: <357677@nixpkgs.nixlore.dev>
References: <357677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357677/commits/b468a08276b1e2709168a4d8f04c63360c2140a9
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used previously for pgvecto-rs 0.3.0, which has now been upgraded to
0.4.0, thus this is no longer needed.
---
 pkgs/development/tools/rust/cargo-pgrx/default.nix | 6 ------
 pkgs/top-level/all-packages.nix                    | 1 -
 2 files changed, 7 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
index 48b36e9cb91f..49fd92aefe0f 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/default.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/default.nix
@@ -54,12 +54,6 @@ let
     };
 in
 {
-  cargo-pgrx_0_12_0_alpha_1 = generic {
-    version = "0.12.0-alpha.1";
-    hash = "sha256-0m9oaqjU42RYyttkTihADDrRMjr2WoK/8sInZALeHws=";
-    cargoHash = "sha256-9XTIcpoCnROP63ZTDgMMMmj0kPggiTazKlKQfCgXKzk=";
-  };
-
   cargo-pgrx_0_12_5 = generic {
     version = "0.12.5";
     hash = "sha256-U2kF+qjQwMTaocv5f4p5y3qmPUsTzdvAp8mz9cn/COw=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f816e892c21..ac1ab33adaeb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6975,7 +6975,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation CoreServices Security SystemConfiguration;
   };
   inherit (callPackages ../development/tools/rust/cargo-pgrx { })
-    cargo-pgrx_0_12_0_alpha_1
     cargo-pgrx_0_12_5
     cargo-pgrx_0_12_6
     ;
