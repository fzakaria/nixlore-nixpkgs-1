From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] motoc: 0.3.1 -> 0.3.3
Date: Sun, 20 Oct 2024 11:34:31 +0000
Message-ID: <350005.patch.9193757c8e49@nixpkgs.nixlore.dev>
In-Reply-To: <350005@nixpkgs.nixlore.dev>
References: <350005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350005/commits/9193757c8e491d87a67c27b6c7ca1617737c2555
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/motoc/Cargo.lock  | 2 +-
 pkgs/by-name/mo/motoc/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/motoc/Cargo.lock b/pkgs/by-name/mo/motoc/Cargo.lock
index e6b1027f6726..a5badfc41f7d 100644
--- a/pkgs/by-name/mo/motoc/Cargo.lock
+++ b/pkgs/by-name/mo/motoc/Cargo.lock
@@ -511,7 +511,7 @@ dependencies = [
 
 [[package]]
 name = "motoc"
-version = "0.3.1"
+version = "0.3.3"
 dependencies = [
  "anyhow",
  "bindgen 0.70.1",
diff --git a/pkgs/by-name/mo/motoc/package.nix b/pkgs/by-name/mo/motoc/package.nix
index 23b0b6b135a4..d33e2c60670a 100644
--- a/pkgs/by-name/mo/motoc/package.nix
+++ b/pkgs/by-name/mo/motoc/package.nix
@@ -8,13 +8,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "motoc";
-  version = "0.3.1";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "galister";
     repo = "motoc";
     rev = "refs/tags/v${version}";
-    hash = "sha256-119RWsAM5kKjsxA6wGdjhB99G31QaYlZBRaFCg5TtmI=";
+    hash = "sha256-AmHTnCUTHoeLsOJrD35BooU9mZr5ctoCJmjW5CaTYBY=";
   };
 
   cargoLock = {
