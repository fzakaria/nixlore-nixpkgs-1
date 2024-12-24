From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tun2proxy: 0.6.0 -> 0.6.6
Date: Tue, 24 Dec 2024 23:32:38 +0000
Message-ID: <368023.patch.ca9791ac7a18@nixpkgs.nixlore.dev>
In-Reply-To: <368023@nixpkgs.nixlore.dev>
References: <368023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368023/commits/ca9791ac7a185c40f1c2f1caaa00b1a850887183
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tun2proxy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tu/tun2proxy/package.nix b/pkgs/by-name/tu/tun2proxy/package.nix
index 984cafc2d9fa..005930a353ce 100644
--- a/pkgs/by-name/tu/tun2proxy/package.nix
+++ b/pkgs/by-name/tu/tun2proxy/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "tun2proxy";
-  version = "0.6.0";
+  version = "0.6.6";
 
   src = fetchFromGitHub {
     owner = "tun2proxy";
     repo = "tun2proxy";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-LY7vVD85GVFqARYOBDeb4fS6rL2PwPXYXIAJtwm2goo=";
+    tag = "v${version}";
+    hash = "sha256-ylzzeIpM03uWpfoseo+ELVGwoqgc99+KXPQJQj9TcEo=";
   };
 
-  cargoHash = "sha256-o/zQjWR9qNs0XVL/dcRiMHgj+8Xvl6vVl/Yw5iLhroI=";
+  cargoHash = "sha256-HkjoJltqlxU3R3ANIoFTX8B2gUpa94cMbNnUZoLnXSU=";
 
   cargoPatches = [
     ./Cargo.lock.patch
