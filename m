From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] blend2d: 0.10 -> 0.12
Date: Fri, 21 Mar 2025 09:19:27 +0000
Message-ID: <391785.patch.31a97f9e95bc@nixpkgs.nixlore.dev>
In-Reply-To: <391785@nixpkgs.nixlore.dev>
References: <391785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391785/commits/31a97f9e95bc60a24129154acf11143d3c68e42b
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blend2d/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bl/blend2d/package.nix b/pkgs/by-name/bl/blend2d/package.nix
index dd5867950e9c..6963e12f5b9d 100644
--- a/pkgs/by-name/bl/blend2d/package.nix
+++ b/pkgs/by-name/bl/blend2d/package.nix
@@ -8,16 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "blend2d";
-  # Note: this is an outdated version for pdf4qt, but vcpkg also uses it
-  # See 'Commit Hashes' in https://blend2d.com/download.html for newest
-  # If the newest version is needed, we can rename this package.
-  version = "0.10";
+  version = "0.12";
 
   src = fetchFromGitHub {
     owner = "blend2d";
     repo = "blend2d";
-    rev = "452d549751188b04367b5af46c040cb737f5f76c";
-    hash = "sha256-LDhnXsp/V1A3YqVyjBVaL7/V6Nhts/1E9hRhl2P293o=";
+    rev = "717cbf4bc0f2ca164cf2f0c48f0497779241b6c5";
+    hash = "sha256-L3wDsjy0cocncZqKLy8in2yirrFJoqU3tFBfeBxlhs0=";
   };
 
   outputs = [
