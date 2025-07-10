From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/87] agdaPackages.cubical-mini: nightly-20241214 -> 0.5-unstable-2025-06-13
Date: Thu, 10 Jul 2025 21:34:42 +0000
Message-ID: <424162.patch.5a6da0e102b1@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/5a6da0e102b135824904c7227902ccbab572e1a2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/agda/cubical-mini/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/agda/cubical-mini/default.nix b/pkgs/development/libraries/agda/cubical-mini/default.nix
index 385d99b96ada..1a9107f6b4e6 100644
--- a/pkgs/development/libraries/agda/cubical-mini/default.nix
+++ b/pkgs/development/libraries/agda/cubical-mini/default.nix
@@ -8,13 +8,13 @@
 
 mkDerivation rec {
   pname = "cubical-mini";
-  version = "nightly-20241214";
+  version = "0.5-unstable-2025-06-13";
 
   src = fetchFromGitHub {
     repo = pname;
     owner = "cmcmA20";
-    rev = "ab18320018ddc0055db60d4bb5560d31909c5b78";
-    hash = "sha256-32qXY9KbProdPwqHxSkwO74Oqx65rTzoXtH2SpRB3OM=";
+    rev = "1776874d13d0b811e6eeb70d0e5a52b4d2a978d2";
+    hash = "sha256-UxWOS+uzP9aAaMdSueA2CAuzWkImGAoKxroarcgpk+w=";
   };
 
   nativeBuildInputs = [
