From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinymist: 0.11.15 -> 0.11.16
Date: Sat, 20 Jul 2024 22:23:08 +0000
Message-ID: <328756.patch.75fe2c1c12e3@nixpkgs.nixlore.dev>
In-Reply-To: <328756@nixpkgs.nixlore.dev>
References: <328756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328756/commits/75fe2c1c12e3911746d35218f9d5dfacba686978
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Myriad-Dreamin/tinymist/compare/refs/tags/v0.11.15...v0.11.16

Changelog: https://github.com/Myriad-Dreamin/tinymist/blob/refs/tags/v0.11.16/CHANGELOG.md
---
 .../myriad-dreamin.tinymist/default.nix       |  2 +-
 pkgs/by-name/ti/tinymist/Cargo.lock           | 28 +++++++++++--------
 pkgs/by-name/ti/tinymist/package.nix          |  7 +++--
 3 files changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix b/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix
index 56460f2655ba..d21c263338bb 100644
--- a/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix
@@ -11,7 +11,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     name = "tinymist";
     publisher = "myriad-dreamin";
     inherit (tinymist) version;
-    hash = "sha256-ekbk4nBigsBOW5bc2ETVCygFjLFqZgLNMbFKprb1HqE=";
+    hash = "sha256-AB+jLcY9VfJgqcbh8PEZ9nRiJPv4EcSG1arSeW6dCBo=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ti/tinymist/Cargo.lock b/pkgs/by-name/ti/tinymist/Cargo.lock
index 50431aa2c13c..2b1982415da2 100644
--- a/pkgs/by-name/ti/tinymist/Cargo.lock
+++ b/pkgs/by-name/ti/tinymist/Cargo.lock
@@ -439,8 +439,10 @@ checksum = "a21f936df1771bf62b77f047b726c4625ff2e8aa607c01ec06e5a05bd8463401"
 dependencies = [
  "android-tzdata",
  "iana-time-zone",
+ "js-sys",
  "num-traits",
  "serde",
+ "wasm-bindgen",
  "windows-targets 0.52.6",
 ]
 
@@ -3498,7 +3500,7 @@ dependencies = [
 
 [[package]]
 name = "sync-lsp"
-version = "0.11.15"
+version = "0.11.16"
 dependencies = [
  "anyhow",
  "clap",
@@ -3637,7 +3639,7 @@ dependencies = [
 
 [[package]]
 name = "tests"
-version = "0.11.15"
+version = "0.11.16"
 dependencies = [
  "insta",
  "lsp-server",
@@ -3734,12 +3736,13 @@ dependencies = [
 
 [[package]]
 name = "tinymist"
-version = "0.11.15"
+version = "0.11.16"
 dependencies = [
  "anyhow",
  "async-trait",
  "base64 0.22.1",
  "cargo_metadata",
+ "chrono",
  "clap",
  "clap_builder",
  "clap_complete",
@@ -3766,7 +3769,7 @@ dependencies = [
  "serde",
  "serde_json",
  "sync-lsp",
- "tinymist-assets 0.11.15 (registry+https://github.com/rust-lang/crates.io-index)",
+ "tinymist-assets 0.11.16 (registry+https://github.com/rust-lang/crates.io-index)",
  "tinymist-query",
  "tinymist-render",
  "tokio",
@@ -3793,20 +3796,21 @@ dependencies = [
 
 [[package]]
 name = "tinymist-assets"
-version = "0.11.15"
+version = "0.11.16"
 
 [[package]]
 name = "tinymist-assets"
-version = "0.11.15"
+version = "0.11.16"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9a903925a80e7eb0726472180da9b8a7cc7d14bc97f639e32110aa597f77f6e4"
+checksum = "062cb57e1c109783370323fd2aa7c5160b3b1e169bf7f5fffb196e8157bedcd3"
 
 [[package]]
 name = "tinymist-query"
-version = "0.11.15"
+version = "0.11.16"
 dependencies = [
  "anyhow",
  "biblatex",
+ "chrono",
  "comemo 0.4.0",
  "dashmap",
  "ecow 0.2.2",
@@ -3848,7 +3852,7 @@ dependencies = [
 
 [[package]]
 name = "tinymist-render"
-version = "0.11.15"
+version = "0.11.16"
 dependencies = [
  "base64 0.22.1",
  "log",
@@ -4123,7 +4127,7 @@ checksum = "42ff0bf0c66b8238c6f3b578df37d0b7848e55df8577b3f74f92a69acceeb825"
 
 [[package]]
 name = "typlite"
-version = "0.11.15"
+version = "0.11.16"
 dependencies = [
  "insta",
  "typst-syntax 0.11.1",
@@ -4234,7 +4238,7 @@ dependencies = [
 
 [[package]]
 name = "typst-preview"
-version = "0.11.15"
+version = "0.11.16"
 dependencies = [
  "clap",
  "comemo 0.4.0",
@@ -4245,7 +4249,7 @@ dependencies = [
  "once_cell",
  "serde",
  "serde_json",
- "tinymist-assets 0.11.15 (registry+https://github.com/rust-lang/crates.io-index)",
+ "tinymist-assets 0.11.16 (registry+https://github.com/rust-lang/crates.io-index)",
  "tokio",
  "tokio-tungstenite",
  "typst",
diff --git a/pkgs/by-name/ti/tinymist/package.nix b/pkgs/by-name/ti/tinymist/package.nix
index f2b856032cd1..a05bd915fcaf 100644
--- a/pkgs/by-name/ti/tinymist/package.nix
+++ b/pkgs/by-name/ti/tinymist/package.nix
@@ -16,13 +16,13 @@ rustPlatform.buildRustPackage rec {
   pname = "tinymist";
   # Please update the corresponding vscode extension when updating
   # this derivation.
-  version = "0.11.15";
+  version = "0.11.16";
 
   src = fetchFromGitHub {
     owner = "Myriad-Dreamin";
     repo = "tinymist";
     rev = "refs/tags/v${version}";
-    hash = "sha256-s0TGi0HNZrl5BdI/QmDB33lsKkoO/RH1FOJheWYvS8k=";
+    hash = "sha256-5UNgjK4636XXjUaq2XqYs1a7vY1b+0OGZbI0xajSVcc=";
   };
 
   cargoLock = {
@@ -51,6 +51,9 @@ rustPlatform.buildRustPackage rec {
 
   checkFlags = [
     "--skip=e2e"
+    # Fails because of missing `creation_timestamp` field
+    # https://github.com/NixOS/nixpkgs/pull/328756#issuecomment-2241322796
+    "--skip=test_config_update"
   ];
 
   passthru = {
