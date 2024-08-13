From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-semver-checks: inline pname
Date: Tue, 13 Aug 2024 14:21:39 +0000
Message-ID: <334394.patch.3f89fb05fca5@nixpkgs.nixlore.dev>
In-Reply-To: <334394@nixpkgs.nixlore.dev>
References: <334394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334394/commits/3f89fb05fca577d6636d19b1f4fbdc8dbeed8e9e
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-semver-checks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-semver-checks/default.nix b/pkgs/development/tools/rust/cargo-semver-checks/default.nix
index 79003ffa2cd4..70a8a6d0a156 100644
--- a/pkgs/development/tools/rust/cargo-semver-checks/default.nix
+++ b/pkgs/development/tools/rust/cargo-semver-checks/default.nix
@@ -8,13 +8,13 @@
 , git
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "cargo-semver-checks";
   version = "0.33.0-unstable-2024-08-04";
 
   src = fetchFromGitHub {
     owner = "obi1kenobi";
-    repo = pname;
+    repo = "cargo-semver-checks";
     rev = "0d956d3dba2dffb5615d9333834cbcc21e8943c9";
     hash = "sha256-7r4QFfIUvQe9EHlr5pfoXguxcf6uJA+6NXqHvFpM47w=";
   };
