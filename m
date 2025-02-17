From: "merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memogram: 0.2.2 -> 0.2.4
Date: Mon, 17 Feb 2025 20:47:24 +0000
Message-ID: <382924.patch.0ff5e5ebc255@nixpkgs.nixlore.dev>
In-Reply-To: <382924@nixpkgs.nixlore.dev>
References: <382924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382924/commits/0ff5e5ebc255f819cc91faedd5efb9f0abf6bd7a
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memogram/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/memogram/package.nix b/pkgs/by-name/me/memogram/package.nix
index 1fef943879bb..9205ea5d3f5b 100644
--- a/pkgs/by-name/me/memogram/package.nix
+++ b/pkgs/by-name/me/memogram/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule rec {
   pname = "memogram";
-  version = "0.2.2";
+  version = "0.2.4";
 
   src = fetchFromGitHub {
     owner = "usememos";
     repo = "telegram-integration";
     tag = "v${version}";
-    hash = "sha256-CUo5fPWNE4FP1Dtwb1rPNSPP/CAJvYGYYIMAx/oeSOc=";
+    hash = "sha256-nhNVo8Bp/g/IWyj548BQlyxPy1t3DDCyLmInDwQCH4c=";
   };
 
-  vendorHash = "sha256-BDGA7GpXS3/esBvb3+rC8ZgtER2OgBJ1bHZ6AHP/i4s=";
+  vendorHash = "sha256-g8mAG5l2juOVaem2xk+pPVzKYNJHbWbkS/D0LwF+XdM=";
 
   subPackages = [ "bin/memogram" ];
 
