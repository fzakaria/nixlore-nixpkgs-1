From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemmy-server: 0.19.21 -> 0.19.22
Date: Fri, 11 Dec 2026 17:18:48 +0000
Message-ID: <600916.patch.6112b416df10@nixpkgs.nixlore.dev>
In-Reply-To: <600916@nixpkgs.nixlore.dev>
References: <600916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600916/commits/6112b416df10e7ce6b8f7c1907f27e3627c08c2e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a003dadbf37ef6a532eb00287c70738118376c4f)
---
 pkgs/by-name/le/lemmy-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lemmy-server/package.nix b/pkgs/by-name/le/lemmy-server/package.nix
index 9b4b2a2f7413..70535b716278 100644
--- a/pkgs/by-name/le/lemmy-server/package.nix
+++ b/pkgs/by-name/le/lemmy-server/package.nix
@@ -17,13 +17,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lemmy-server";
-  version = "0.19.21";
+  version = "0.19.22";
 
   src = fetchFromGitHub {
     owner = "LemmyNet";
     repo = "lemmy";
     tag = finalAttrs.version;
-    hash = "sha256-8PB3/XoDqzaptwwzqZSZjPYIcEHoasXsKPn1wwIUsEw=";
+    hash = "sha256-2e7H3+Zs2x3iVFzj1Xaj1DLQ1ZEbEm4KpO1NJtdR1r4=";
     fetchSubmodules = true;
   };
 
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     echo 'pub const VERSION: &str = "${finalAttrs.version}";' > crates/utils/src/version.rs
   '';
 
-  cargoHash = "sha256-GjuP5ci1f6xGGrDkS8KyfP15Owj42YNITfK3T4MuHp0=";
+  cargoHash = "sha256-7PbCiP3smT2ncdb/l0kc0hb8P0xosDsCWkKPtHBGNpg=";
 
   buildInputs = [
     aws-lc
