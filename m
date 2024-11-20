From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] cargo-pgrx_0_11_2: remove
Date: Wed, 20 Nov 2024 21:27:33 +0000
Message-ID: <357670.patch.7faa64b0aa79@nixpkgs.nixlore.dev>
In-Reply-To: <357670@nixpkgs.nixlore.dev>
References: <357670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357670/commits/7faa64b0aa79fa16de9a983a0906de89ae0da097
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unused in nixpkgs.
---
 pkgs/development/tools/rust/cargo-pgrx/default.nix | 6 ------
 pkgs/top-level/all-packages.nix                    | 1 -
 2 files changed, 7 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
index 65d80ccc5396..b5a741cbf420 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/default.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/default.nix
@@ -54,12 +54,6 @@ let
     };
 in
 {
-  cargo-pgrx_0_11_2 = generic {
-    version = "0.11.2";
-    hash = "sha256-8NlpMDFaltTIA8G4JioYm8LaPJ2RGKH5o6sd6lBHmmM=";
-    cargoHash = "sha256-qTb3JV3u42EilaK2jP9oa5D09mkuHyRbGGRs9Rg4TzI=";
-  };
-
   cargo-pgrx_0_11_3 = generic {
     version = "0.11.3";
     hash = "sha256-UHIfwOdXoJvR4Svha6ud0FxahP1wPwUtviUwUnTmLXU=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1aaf3fbf984e..843cf961573f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7003,7 +7003,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation CoreServices Security SystemConfiguration;
   };
   inherit (callPackages ../development/tools/rust/cargo-pgrx { })
-    cargo-pgrx_0_11_2
     cargo-pgrx_0_11_3
     cargo-pgrx_0_12_0_alpha_1
     cargo-pgrx_0_12_6
