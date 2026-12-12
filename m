From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oklch-color-picker: 2.4.3 -> 2.4.4
Date: Sat, 12 Dec 2026 18:59:18 +0000
Message-ID: <601475.patch.13d9acb81696@nixpkgs.nixlore.dev>
In-Reply-To: <601475@nixpkgs.nixlore.dev>
References: <601475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601475/commits/13d9acb816962acc13436fe6fb82a6a39c676516
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/oklch-color-picker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ok/oklch-color-picker/package.nix b/pkgs/by-name/ok/oklch-color-picker/package.nix
index da0169038d79..c5a9e6129ccc 100644
--- a/pkgs/by-name/ok/oklch-color-picker/package.nix
+++ b/pkgs/by-name/ok/oklch-color-picker/package.nix
@@ -20,16 +20,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oklch-color-picker";
-  version = "2.4.3";
+  version = "2.4.4";
 
   src = fetchFromGitHub {
     owner = "eero-lehtinen";
     repo = "oklch-color-picker";
     tag = finalAttrs.version;
-    hash = "sha256-ktgxOEg+Za9930bUjmapYR449q6f+bq+EpeKvjRVN8M=";
+    hash = "sha256-ty1zv6E9vBnG2QedbdZQcEcOPwKFCUlGCYXFxrTK/bY=";
   };
 
-  cargoHash = "sha256-EtPJ+TPQvpifIzYDgoyfw2yYFZ/USmCd1bh2//9r08c=";
+  cargoHash = "sha256-A8fu+hqA+sTuyqLXZI97RKLZciRAnjA8/WwPBDKune0=";
 
   nativeBuildInputs = [
     copyDesktopItems
