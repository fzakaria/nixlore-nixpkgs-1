From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-semver-checks: 0.33.0 -> 0.33.0-unstable-2024-08-04
Date: Tue, 13 Aug 2024 14:21:38 +0000
Message-ID: <334394.patch.c0e0f15331b9@nixpkgs.nixlore.dev>
In-Reply-To: <334394@nixpkgs.nixlore.dev>
References: <334394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334394/commits/c0e0f15331b9661d4f9557ba190d9b4ceaefb72b
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-semver-checks/default.nix         | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-semver-checks/default.nix b/pkgs/development/tools/rust/cargo-semver-checks/default.nix
index ee0376db72e5..79003ffa2cd4 100644
--- a/pkgs/development/tools/rust/cargo-semver-checks/default.nix
+++ b/pkgs/development/tools/rust/cargo-semver-checks/default.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-semver-checks";
-  version = "0.33.0";
+  version = "0.33.0-unstable-2024-08-04";
 
   src = fetchFromGitHub {
     owner = "obi1kenobi";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-E9jEZXD7nY90v35y4Wv1cUp2aoKzC7dR9bFOTI+2fqo=";
+    rev = "0d956d3dba2dffb5615d9333834cbcc21e8943c9";
+    hash = "sha256-7r4QFfIUvQe9EHlr5pfoXguxcf6uJA+6NXqHvFpM47w=";
   };
 
-  cargoHash = "sha256-1lHF8S0Xf5iOLQyARoYeWGGC9i68GVpk3EvSHo21Q2w=";
+  cargoHash = "sha256-aViLwSvTQZ2WFg7VX4nCV1q4vlGKVwCVzQeoDap1SAE=";
 
   nativeBuildInputs = [
     cmake
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage rec {
     description = "Tool to scan your Rust crate for semver violations";
     mainProgram = "cargo-semver-checks";
     homepage = "https://github.com/obi1kenobi/cargo-semver-checks";
-    changelog = "https://github.com/obi1kenobi/cargo-semver-checks/releases/tag/v${version}";
+    changelog = "https://github.com/obi1kenobi/cargo-semver-checks/releases/tag/v0.33.0";
     license = with licenses; [ mit /* or */ asl20 ];
     maintainers = with maintainers; [ figsoda matthiasbeyer ];
   };
