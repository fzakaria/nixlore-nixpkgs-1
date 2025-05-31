From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprswitch: 3.3.2 -> 4.0.0
Date: Sat, 31 May 2025 14:00:53 +0000
Message-ID: <412674.patch.62c6e728312e@nixpkgs.nixlore.dev>
In-Reply-To: <412674@nixpkgs.nixlore.dev>
References: <412674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412674/commits/62c6e728312e807b63ca505f457abc10c40b289f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprswitch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprswitch/package.nix b/pkgs/by-name/hy/hyprswitch/package.nix
index 0eb1b46fc724..b7eb0bfa8fc7 100644
--- a/pkgs/by-name/hy/hyprswitch/package.nix
+++ b/pkgs/by-name/hy/hyprswitch/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyprswitch";
-  version = "3.3.2";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "H3rmt";
     repo = "hyprswitch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cmo544QvdacVTHPqmc6er4xnSSc63e6Z71BS0FxSklE=";
+    hash = "sha256-k3mxR4xp+BLwc75cM3t3K1WA1TCSULzowUsu5ISnfdY=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-DEifup2oAcqZplx2JoN3hkP1VmxwYVFS8ZqfpR80baA=";
+  cargoHash = "sha256-8+p3K1kAahMExNUV5AX7jDJzmEVvPsy83JyEY6yskh0=";
 
   nativeBuildInputs = [
     wrapGAppsHook4
