From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayfirePlugins.wayfire-shadows: 0-unstable-2024-08-30 -> 0-unstable-2025-03-04
Date: Wed, 05 Mar 2025 14:57:04 +0000
Message-ID: <387312.patch.9731031c17be@nixpkgs.nixlore.dev>
In-Reply-To: <387312@nixpkgs.nixlore.dev>
References: <387312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387312/commits/9731031c17beb8580d46328b801dc89e84caefa1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/wayfire/wayfire-shadows.nix             | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/wayfire/wayfire-shadows.nix b/pkgs/applications/window-managers/wayfire/wayfire-shadows.nix
index e2cc98b6c147..0abd91739be7 100644
--- a/pkgs/applications/window-managers/wayfire/wayfire-shadows.nix
+++ b/pkgs/applications/window-managers/wayfire/wayfire-shadows.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wayfire-shadows";
-  version = "0-unstable-2024-08-30";
+  version = "0-unstable-2025-03-04";
 
   src = fetchFromGitHub {
     owner = "timgott";
     repo = "wayfire-shadows";
-    rev = "11c8ab63c1cde663a38502c6ecaeec980920c4d1";
-    hash = "sha256-/utqJevG7fn/kX81eDIN/SDvVa3rzNBe1crkHfMx8qo=";
+    rev = "8257a4f04670d8baf29e2d9cee0d78f978f0233f";
+    hash = "sha256-cRayvjbolVxWtr1PbLSjxtIpZogTJaoAMxPOcZ+zBT8=";
   };
 
   nativeBuildInputs = [
