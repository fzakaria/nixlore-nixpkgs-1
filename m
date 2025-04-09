From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steel: 0.6.0-unstable-2025-03-28 -> 0.6.0-unstable-2025-04-08
Date: Wed, 09 Apr 2025 08:16:58 +0000
Message-ID: <397304.patch.1913a364e047@nixpkgs.nixlore.dev>
In-Reply-To: <397304@nixpkgs.nixlore.dev>
References: <397304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397304/commits/1913a364e047d0c2860e4ed89d75c91d738288c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
index 7b3289bfb5ed..7f4d88d8e562 100644
--- a/pkgs/by-name/st/steel/package.nix
+++ b/pkgs/by-name/st/steel/package.nix
@@ -20,13 +20,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "steel";
-  version = "0.6.0-unstable-2025-03-28";
+  version = "0.6.0-unstable-2025-04-08";
 
   src = fetchFromGitHub {
     owner = "mattwparas";
     repo = "steel";
-    rev = "2f0fba8b16a3fbab083cedcf09974514b3a29d25";
-    hash = "sha256-i/bmZFoC3fRocO1KeCPGB9K/0yEAcKlLh56N+r1V7CI=";
+    rev = "764cc318dd427f7502f0c7f2a3bb9f1ba4705cd7";
+    hash = "sha256-Uxqy8vzRgQ3B/aAUV04OQumWrD9l4RNx1BX20R6lfAE=";
   };
 
   useFetchCargoVendor = true;
