From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avbroot: 3.40.0 -> 3.41.0
Date: Fri, 11 Dec 2026 18:11:45 +0000
Message-ID: <600940.patch.699746b21a75@nixpkgs.nixlore.dev>
In-Reply-To: <600940@nixpkgs.nixlore.dev>
References: <600940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600940/commits/699746b21a75c34a0ef7fca12c28546e91df258f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avbroot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/avbroot/package.nix b/pkgs/by-name/av/avbroot/package.nix
index 2e31124f2bf6..dc1a6faf2059 100644
--- a/pkgs/by-name/av/avbroot/package.nix
+++ b/pkgs/by-name/av/avbroot/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "avbroot";
-  version = "3.40.0";
+  version = "3.41.0";
 
   src = fetchFromGitHub {
     owner = "chenxiaolong";
     repo = "avbroot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zxyyEsCUNfHq9ylIepA6u3zx7U/yvLgC0BzkH+fCOT8=";
+    hash = "sha256-RPNOztqMxs2g9D82+Xa3CoiMSnSCBpbU/HKDCGUXjXQ=";
   };
 
-  cargoHash = "sha256-B1tqXoHgp7qarTqNUOLcmF8hBDV9uJvrSxoLxdPxVow=";
+  cargoHash = "sha256-+hH5gfYq/Sr6D2Gze2eo5m3I22xdLhXHH3N48wZam6I=";
 
   nativeBuildInputs = [
     pkg-config
