From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] navi: 2.23.0 -> 2.24.0
Date: Tue, 11 Feb 2025 18:22:13 +0000
Message-ID: <381239.patch.3f5d6238bd42@nixpkgs.nixlore.dev>
In-Reply-To: <381239@nixpkgs.nixlore.dev>
References: <381239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381239/commits/3f5d6238bd42a72621749e8ca77148eb3f9c9715
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/navi/package.nix b/pkgs/by-name/na/navi/package.nix
index ceb78187253c..2d2ff99c9962 100644
--- a/pkgs/by-name/na/navi/package.nix
+++ b/pkgs/by-name/na/navi/package.nix
@@ -13,17 +13,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "navi";
-  version = "2.23.0";
+  version = "2.24.0";
 
   src = fetchFromGitHub {
     owner = "denisidoro";
     repo = "navi";
     tag = "v${version}";
-    hash = "sha256-pqBTrHBvsuosyQqCnSiI3+pOe2J6XeIQ8dai+kTVFjc=";
+    hash = "sha256-zvqxVu147u/m/4B3fhbuQ46txGMrlgQv9d4GGiR8SoQ=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-KbtP7zJJDBRy0ZSka8/4G0ftXB8r7//hgUzgT6E7fP8=";
+  cargoHash = "sha256-tQCm8KMVWo6KiKVOMDitHtDXwYGM7INXcT+7fEEiIiI=";
 
   nativeBuildInputs = [ makeWrapper ];
 
