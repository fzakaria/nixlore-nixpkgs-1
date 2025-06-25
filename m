From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deploy-rs: 0-unstable-2024-06-12 -> 0-unstable-2025-06-05
Date: Wed, 25 Jun 2025 18:26:02 +0000
Message-ID: <419993.patch.ee37e9ee82f9@nixpkgs.nixlore.dev>
In-Reply-To: <419993@nixpkgs.nixlore.dev>
References: <419993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419993/commits/ee37e9ee82f9c415af7926fab195c26d41502f05
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 431ff6f6d770d7c2cd6ee56b8b601017ad03a882)
---
 pkgs/by-name/de/deploy-rs/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/deploy-rs/package.nix b/pkgs/by-name/de/deploy-rs/package.nix
index e618554e01b5..ecd717721468 100644
--- a/pkgs/by-name/de/deploy-rs/package.nix
+++ b/pkgs/by-name/de/deploy-rs/package.nix
@@ -6,23 +6,26 @@
 
 rustPlatform.buildRustPackage {
   pname = "deploy-rs";
-  version = "0-unstable-2024-06-12";
+  version = "0-unstable-2025-06-05";
 
   src = fetchFromGitHub {
     owner = "serokell";
     repo = "deploy-rs";
-    rev = "3867348fa92bc892eba5d9ddb2d7a97b9e127a8a";
-    hash = "sha256-FaGrf7qwZ99ehPJCAwgvNY5sLCqQ3GDiE/6uLhxxwSY=";
+    rev = "6bc76b872374845ba9d645a2f012b764fecd765f";
+    hash = "sha256-hXh76y/wDl15almBcqvjryB50B0BaiXJKk20f314RoE=";
   };
 
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-e+Exc0lEamAieZ7QHJBYvmnmM/9YHdLRD3La4U5FRMo=";
+  cargoHash = "sha256-9O93YTEz+e2oxenE0gwxsbz55clbKo9+37yVOqz7ErE=";
 
   meta = {
     description = "Multi-profile Nix-flake deploy tool";
     homepage = "https://github.com/serokell/deploy-rs";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ teutat3s ];
+    maintainers = with lib.maintainers; [
+      teutat3s
+      jk
+    ];
+    teams = [ lib.teams.serokell ];
     mainProgram = "deploy";
   };
 }
