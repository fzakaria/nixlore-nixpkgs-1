From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rocwmma: 6.0.2 -> 6.1.0
Date: Tue, 23 Apr 2024 04:18:59 +0000
Message-ID: <306175.patch.c2e3be96a5db@nixpkgs.nixlore.dev>
In-Reply-To: <306175@nixpkgs.nixlore.dev>
References: <306175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306175/commits/c2e3be96a5db754e1474f16ac599c7ef50aadf08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/rocwmma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/rocwmma/default.nix b/pkgs/development/rocm-modules/6/rocwmma/default.nix
index da7791f51a3a..f1fa5b256719 100644
--- a/pkgs/development/rocm-modules/6/rocwmma/default.nix
+++ b/pkgs/development/rocm-modules/6/rocwmma/default.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocwmma";
-  version = "6.0.2";
+  version = "6.1.0";
 
   outputs = [
     "out"
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocWMMA";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-vbC4OuCmEpD38lVq0uXNw86iS4KkL6isOVq6vmlu1oM=";
+    hash = "sha256-G8UHSw3eaTs8Bl6aqNHxJPVQ19rTzobP1thvz7f+qHw=";
   };
 
   patches = lib.optionals (buildTests || buildBenchmarks) [
