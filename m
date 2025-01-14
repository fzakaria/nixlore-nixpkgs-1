From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avalanchego: 1.12.1 -> 1.13.0-fuji
Date: Tue, 14 Jan 2025 07:32:39 +0000
Message-ID: <373657.patch.a6d44c0087ce@nixpkgs.nixlore.dev>
In-Reply-To: <373657@nixpkgs.nixlore.dev>
References: <373657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373657/commits/a6d44c0087ce5062d48bb99fce5e9c8ef3fa6fbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avalanchego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/avalanchego/package.nix b/pkgs/by-name/av/avalanchego/package.nix
index 3b8b276b850f..7446f438b9d5 100644
--- a/pkgs/by-name/av/avalanchego/package.nix
+++ b/pkgs/by-name/av/avalanchego/package.nix
@@ -8,19 +8,19 @@
 
 buildGoModule rec {
   pname = "avalanchego";
-  version = "1.12.1";
+  version = "1.13.0-fuji";
 
   src = fetchFromGitHub {
     owner = "ava-labs";
     repo = "avalanchego";
     tag = "v${version}";
-    hash = "sha256-elbY0KNsOmKSTX61nps2tjIFTJH5Nnqmwq6mWwd88aE=";
+    hash = "sha256-OuYO458aIsNeyMLgU4x2JcZKC5WhLorlLlsikBgkyK4=";
   };
 
   # https://github.com/golang/go/issues/57529
   proxyVendor = true;
 
-  vendorHash = "sha256-HRhgnf6vHBrJTHspH+HwR3g5o63i+dCm7kPuBKdSV8s=";
+  vendorHash = "sha256-XtS5pP1nEftoxWO9pblg2eHZ1KrRlZBvKC49Ys4ghRA=";
 
 
   subPackages = [ "main" ];
