From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: 0.133.5 -> 0.133.7
Date: Fri, 03 May 2024 21:39:58 +0000
Message-ID: <308893.patch.759c4539004e@nixpkgs.nixlore.dev>
In-Reply-To: <308893@nixpkgs.nixlore.dev>
References: <308893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308893/commits/759c4539004e442863ebd487c0d25319a94720c9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zed-industries/zed/compare/refs/tags/v0.133.5...0.133.7

Changelog: https://github.com/zed-industries/zed/releases/tag/v0.133.7
---
 pkgs/by-name/ze/zed-editor/Cargo.lock  | 3 ++-
 pkgs/by-name/ze/zed-editor/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/Cargo.lock b/pkgs/by-name/ze/zed-editor/Cargo.lock
index b45efeb690f5..fd193939f3de 100644
--- a/pkgs/by-name/ze/zed-editor/Cargo.lock
+++ b/pkgs/by-name/ze/zed-editor/Cargo.lock
@@ -4088,6 +4088,7 @@ name = "fsevent"
 version = "0.1.0"
 dependencies = [
  "bitflags 2.4.2",
+ "core-foundation",
  "fsevent-sys 3.1.0",
  "parking_lot",
  "tempfile",
@@ -12607,7 +12608,7 @@ dependencies = [
 
 [[package]]
 name = "zed"
-version = "0.133.5"
+version = "0.133.7"
 dependencies = [
  "activity_indicator",
  "anyhow",
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 9c79b602b469..cc33e17a3f35 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -27,13 +27,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "zed";
-  version = "0.133.5";
+  version = "0.133.7";
 
   src = fetchFromGitHub {
     owner = "zed-industries";
     repo = "zed";
     rev = "refs/tags/v${version}";
-    hash = "sha256-52vWOlaxVcjlKLrBW+anh6i7kfBCD5cTHWcjLFiY9BA=";
+    hash = "sha256-alhOAcp4aika+v9FWnM2UWVLmzXnAhJD0z2WnYwDN8k=";
     fetchSubmodules = true;
   };
 
