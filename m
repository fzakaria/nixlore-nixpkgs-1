From: "Utkarsh Gupta" <utkarshgupta137@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-machete: 0.7.0 -> 0.8.0
Date: Tue, 25 Feb 2025 13:19:54 +0000
Message-ID: <385017.patch.91abfdbe456a@nixpkgs.nixlore.dev>
In-Reply-To: <385017@nixpkgs.nixlore.dev>
References: <385017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385017/commits/91abfdbe456a428904e7708283043505c86b0de8
X-GitHub-Login: utkarshgupta137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-machete/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-machete/package.nix b/pkgs/by-name/ca/cargo-machete/package.nix
index cdb71bf7e3d1..4f4a47448051 100644
--- a/pkgs/by-name/ca/cargo-machete/package.nix
+++ b/pkgs/by-name/ca/cargo-machete/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-machete";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "bnjbvr";
     repo = "cargo-machete";
     rev = "v${version}";
-    hash = "sha256-qOWa2Q7B073b5UssRnUkk24+PkIzl+czWGCcORUc55w=";
+    hash = "sha256-0vlau3leAAonV5E9NAtSqw45eKoZBzHx0BmoEY86Eq8=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-BD7GrVlfMNIqnR/4ncvwKwEu65sFh1jXaeAPTNJF7cw=";
+  cargoHash = "sha256-Oht5V9+DS4vDfd9jcxiMG/gySY5IzhbTY+Ozod4kjko=";
 
   # tests require internet access
   doCheck = false;
