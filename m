From: "Sergey Yakovlev" <selfuryon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kclvm_cli: 0.8.7 -> 0.9.0
Date: Fri, 05 Jul 2024 15:29:56 +0000
Message-ID: <324842.patch.df43dba0833b@nixpkgs.nixlore.dev>
In-Reply-To: <324842@nixpkgs.nixlore.dev>
References: <324842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324842/commits/df43dba0833bf3ad122584556bde82a364a8845d
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kclvm_cli/Cargo.lock       | 2 +-
 pkgs/by-name/kc/kclvm_cli/cargo_lock.patch | 2 +-
 pkgs/by-name/kc/kclvm_cli/package.nix      | 4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/kc/kclvm_cli/Cargo.lock b/pkgs/by-name/kc/kclvm_cli/Cargo.lock
index 2cc4275a3b8a..20776a53bb4a 100644
--- a/pkgs/by-name/kc/kclvm_cli/Cargo.lock
+++ b/pkgs/by-name/kc/kclvm_cli/Cargo.lock
@@ -4,4 +4,4 @@ version = 3
 
 [[package]]
 name = "kclvm_cli"
-version = "0.8.7"
+version = "0.9.0"
diff --git a/pkgs/by-name/kc/kclvm_cli/cargo_lock.patch b/pkgs/by-name/kc/kclvm_cli/cargo_lock.patch
index 7e8b91d02b3d..817f96cfcf70 100644
--- a/pkgs/by-name/kc/kclvm_cli/cargo_lock.patch
+++ b/pkgs/by-name/kc/kclvm_cli/cargo_lock.patch
@@ -7,4 +7,4 @@
 +
 +[[package]]
 +name = "kclvm_cli"
-+version = "0.8.7"
++version = "0.9.0"
diff --git a/pkgs/by-name/kc/kclvm_cli/package.nix b/pkgs/by-name/kc/kclvm_cli/package.nix
index ad1aecafaffd..5af9b164e0be 100644
--- a/pkgs/by-name/kc/kclvm_cli/package.nix
+++ b/pkgs/by-name/kc/kclvm_cli/package.nix
@@ -5,13 +5,13 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "kclvm_cli";
-  version = "0.8.7";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "kcl-lang";
     repo = "kcl";
     rev = "v${version}";
-    hash = "sha256-ieGpuNkzT6AODZYUcEanb7Jpb+PXclnQ9KkdmlehK0o=";
+    hash = "sha256-xVKoH0wu8QP4g/klTidx1wdt/oFoTX5GS/J9uVGgKjo=";
   };
 
   sourceRoot = "source/cli";
