From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlock: 0.5.0 -> 0.6.0
Date: Thu, 19 Dec 2024 00:43:41 +0000
Message-ID: <366379.patch.36024175a89d@nixpkgs.nixlore.dev>
In-Reply-To: <366379@nixpkgs.nixlore.dev>
References: <366379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366379/commits/36024175a89db1b5e4430332d19ef3244364e34a
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlock/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
index c2bf1ba33ef6..40ed5f0bea22 100644
--- a/pkgs/by-name/hy/hyprlock/package.nix
+++ b/pkgs/by-name/hy/hyprlock/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   libGL,
   libxkbcommon,
+  hyprgraphics,
   hyprlang,
   hyprutils,
   pam,
@@ -26,13 +27,13 @@
 
 gcc14Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprlock";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprlock";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-sUIsjWpZLplSJXWyJcDZdvDweksXLH5r9GSkwg0kgBw=";
+    hash = "sha256-41/fFxlGCf1q+WJwdzSidr9+xJ7+td91XQ1+kzrZ+ts=";
   };
 
   strictDeps = true;
@@ -46,6 +47,7 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cairo
     file
+    hyprgraphics
     hyprlang
     hyprutils
     libdrm
