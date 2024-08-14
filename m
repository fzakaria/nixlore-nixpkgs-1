From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cargo-semver-checks: enable more tests
Date: Wed, 14 Aug 2024 22:32:54 +0000
Message-ID: <334718.patch.9493665a54c0@nixpkgs.nixlore.dev>
In-Reply-To: <334718@nixpkgs.nixlore.dev>
References: <334718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334718/commits/9493665a54c08b5c4291f8a826f570e70d188ad9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-semver-checks/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-semver-checks/default.nix b/pkgs/development/tools/rust/cargo-semver-checks/default.nix
index 3fc7becd37ed..704ec34e654e 100644
--- a/pkgs/development/tools/rust/cargo-semver-checks/default.nix
+++ b/pkgs/development/tools/rust/cargo-semver-checks/default.nix
@@ -36,10 +36,6 @@ rustPlatform.buildRustPackage rec {
   ];
 
   checkFlags = [
-    # requires nightly version of cargo-rustdoc
-    "--skip=both_passing_manifest_path_and_directory_works"
-    "--skip=verify_binary_contains_lints"
-
     # requires internet access
     "--skip=detects_target_dependencies"
   ];
