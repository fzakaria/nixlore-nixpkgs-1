From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyperspeedcube: 1.0.7 -> 1.0.12
Date: Wed, 05 Mar 2025 22:08:07 +0000
Message-ID: <387424.patch.b6d691cfa05e@nixpkgs.nixlore.dev>
In-Reply-To: <387424@nixpkgs.nixlore.dev>
References: <387424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387424/commits/b6d691cfa05edee302e4734e2425f33a09891acf
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/HactarCE/Hyperspeedcube/compare/refs/tags/v1.0.7...v1.0.12
---
 pkgs/by-name/hy/hyperspeedcube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyperspeedcube/package.nix b/pkgs/by-name/hy/hyperspeedcube/package.nix
index 94c9eeb3521f..3baa8bbd260c 100644
--- a/pkgs/by-name/hy/hyperspeedcube/package.nix
+++ b/pkgs/by-name/hy/hyperspeedcube/package.nix
@@ -41,17 +41,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "hyperspeedcube";
-  version = "1.0.7";
+  version = "1.0.12";
 
   src = fetchFromGitHub {
     owner = "HactarCE";
     repo = "Hyperspeedcube";
     tag = "v${version}";
-    hash = "sha256-ykFf0dfc8j88Y25tx+G9lic09eHDz3WR+h6+owTeWbU=";
+    hash = "sha256-ctBvc2xANM/gGzDDv8ygSO4nTOiG6iKyuSKnz385PIw=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-VFb4zZgMXGZrmoNn5A+G1kjlW0n8IR8dvO9g2v+HqU8=";
+  cargoHash = "sha256-ebjkEWYeeXHuKQzqbMe8+zVol2vPyLiu7ke5Ng7gbs8=";
 
   nativeBuildInputs = [
     cmake
