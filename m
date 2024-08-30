From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] miracle-wm: 0.3.4 -> 0.3.5
Date: Fri, 30 Aug 2024 11:12:39 +0000
Message-ID: <338386.patch.9edf25c734f1@nixpkgs.nixlore.dev>
In-Reply-To: <338386@nixpkgs.nixlore.dev>
References: <338386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338386/commits/9edf25c734f104bfd8852b78508ccd13ecf3e2ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miracle-wm/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miracle-wm/package.nix b/pkgs/by-name/mi/miracle-wm/package.nix
index f64c97031234..27cc4ecd5902 100644
--- a/pkgs/by-name/mi/miracle-wm/package.nix
+++ b/pkgs/by-name/mi/miracle-wm/package.nix
@@ -10,6 +10,7 @@
   glib,
   glm,
   gtest,
+  json_c,
   libevdev,
   libglvnd,
   libnotify,
@@ -26,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miracle-wm";
-  version = "0.3.4";
+  version = "0.3.5";
 
   src = fetchFromGitHub {
     owner = "mattkae";
     repo = "miracle-wm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-X55qHQxdG0i9THcGsgibBMC2Imq3P3gwuNsLYw14PB0=";
+    hash = "sha256-2OoMkD4ChNXzqqzdOvzYRL0UYU7Uecm5yTXCvG45jCI=";
   };
 
   patches = [
@@ -68,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     glib
     glm
+    json_c
     libevdev
     libglvnd
     libnotify
