From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sm64ex: 0-unstable-2024-07-04 -> 0-unstable-2024-12-17
Date: Fri, 18 Apr 2025 20:50:20 +0000
Message-ID: <399852.patch.88d358d74dbd@nixpkgs.nixlore.dev>
In-Reply-To: <399852@nixpkgs.nixlore.dev>
References: <399852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399852/commits/88d358d74dbd4ac0f62fcfeb06f64c4bfcfb6042
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/sm64ex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sm/sm64ex/package.nix b/pkgs/by-name/sm/sm64ex/package.nix
index 7a2ea046d59a..2f9ab588451f 100644
--- a/pkgs/by-name/sm/sm64ex/package.nix
+++ b/pkgs/by-name/sm/sm64ex/package.nix
@@ -18,13 +18,13 @@ in
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "sm64ex";
-  version = "0-unstable-2024-07-04";
+  version = "0-unstable-2024-12-17";
 
   src = fetchFromGitHub {
     owner = "sm64pc";
     repo = "sm64ex";
-    rev = "20bb444562aa1dba79cf6adcb5da632ba580eec3";
-    hash = "sha256-nw+F0upTetLqib5r5QxmcOauSJccpTydV3soXz9CHLQ=";
+    rev = "d7ca2c04364a6dd0dac58b47151e04e26887e6f0";
+    hash = "sha256-n3ecY97UB/fdTZpy78CB4DxyHyjK+L6AAuNpvnmVoss=";
   };
 
   patches = lib.optionals _60fps [
