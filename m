From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] rusty-path-of-building: 0.3.5 -> 0.3.6
Date: Fri, 11 Dec 2026 15:53:11 +0000
Message-ID: <600860.patch.24a6d96f0b1a@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/24a6d96f0b1a1a349ccf492141602521b2531579
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusty-path-of-building/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rusty-path-of-building/package.nix b/pkgs/by-name/ru/rusty-path-of-building/package.nix
index 6438141d6e48..682ed5a231c5 100644
--- a/pkgs/by-name/ru/rusty-path-of-building/package.nix
+++ b/pkgs/by-name/ru/rusty-path-of-building/package.nix
@@ -20,16 +20,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rusty-path-of-building";
-  version = "0.3.5";
+  version = "0.3.6";
 
   src = fetchFromGitHub {
     owner = "meehl";
     repo = "rusty-path-of-building";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w+mbPFus+a91wZsCxK/vlQjnwHEjTeRKJK7MRUbelTw=";
+    hash = "sha256-g2dKUFE/MtkdopelWEZCtHMFKPGewiyL/B93lpyn7Hw=";
   };
 
-  cargoHash = "sha256-FAJxHua7C/11Lwo2bzXSaenBujthTr92QvNmhCDf7Kw=";
+  cargoHash = "sha256-5iqTH2trYH+w+ZuQOQ8ntSRP8SCnFts5YazwzJV2fUs=";
 
   nativeBuildInputs = [
     pkg-config
