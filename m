From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nzportable.fteqw: 0-unstable-2024-09-11-20-07-31 -> 0-unstable-2024-11-30-14-18-42
Date: Tue, 19 Nov 2024 08:50:06 +0000
Message-ID: <357199.patch.8d6b94c7e89a@nixpkgs.nixlore.dev>
In-Reply-To: <357199@nixpkgs.nixlore.dev>
References: <357199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357199/commits/8d6b94c7e89ab89aa474e08196784a32309993f1
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the current latest commit doesn't compile (see https://github.com/nzp-team/quakec/issues/93)
---
 pkgs/by-name/nz/nzportable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nz/nzportable/package.nix b/pkgs/by-name/nz/nzportable/package.nix
index d34988694dd2..c989b8aedb41 100644
--- a/pkgs/by-name/nz/nzportable/package.nix
+++ b/pkgs/by-name/nz/nzportable/package.nix
@@ -47,7 +47,7 @@
   libxkbcommon,
 }:
 let
-  fteqwVersion = "0-unstable-2024-09-11-20-07-31";
+  fteqwVersion = "0-unstable-2024-11-30-14-18-42";
 
   # We use the youngest version of all of the dependencies as the version number.
   # This is similar to what upstream uses, except ours is a bit more accurate
@@ -76,8 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "nzp-team";
     repo = "fteqw";
-    rev = "593345a7f03245fc45580ac252857e5db5105033";
-    hash = "sha256-ANDHh4PKh8fAvbBiiW47l1XeGOCes0Sg595+65NFG6w=";
+    rev = "91e23786b4b3d8557bc421ebd8559264d407c7c2";
+    hash = "sha256-GI2fshnRLuQytWtQo4hwcFH77zgdUESpQCniO5Zv3vc=";
   };
 
   nativeBuildInputs = [
