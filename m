From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: 2.0.0-unstable-2025-06-07 -> 2.0.0-unstable-2025-07-09
Date: Sat, 12 Jul 2025 22:45:31 +0000
Message-ID: <424697.patch.adeb2e58a566@nixpkgs.nixlore.dev>
In-Reply-To: <424697@nixpkgs.nixlore.dev>
References: <424697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424697/commits/adeb2e58a5662ad4beebb12988a8e890c259f506
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sioyek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index 54e8dd02bb77..fd19b798dce8 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sioyek";
-  version = "2.0.0-unstable-2025-06-07";
+  version = "2.0.0-unstable-2025-07-09";
 
   src = fetchFromGitHub {
     owner = "ahrm";
     repo = "sioyek";
-    rev = "5726ccd9d28327c462e4853822ef55ef486e1e4d";
-    hash = "sha256-ANZYsOuTUEp5agbCdBX2uqTh8XKx53bMJn5UPpmKixY=";
+    rev = "8d173d993738d78559da035cc051f2eb40df41e6";
+    hash = "sha256-ZjITJ26zV6QOZ8qLHUyKza6YZAPxzV5k3pOVyqRCoIE=";
   };
 
   buildInputs =
