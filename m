From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmserve: 1.1.0 -> 1.2.0
Date: Wed, 12 Feb 2025 15:43:40 +0000
Message-ID: <381490.patch.4a55655a94b9@nixpkgs.nixlore.dev>
In-Reply-To: <381490@nixpkgs.nixlore.dev>
References: <381490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381490/commits/4a55655a94b9f8a7716f49e24e75b9a7e37ab098
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmserve/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wasmserve/package.nix b/pkgs/by-name/wa/wasmserve/package.nix
index 8369096b78dd..9e641f9fe1cf 100644
--- a/pkgs/by-name/wa/wasmserve/package.nix
+++ b/pkgs/by-name/wa/wasmserve/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "wasmserve";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "hajimehoshi";
     repo = "wasmserve";
     rev = "v${version}";
-    hash = "sha256-e+pHwk+xJVc+Ki0iJC2B+W8ZN4mEawEQNyGhwITBDlo=";
+    hash = "sha256-k8g5ZCMm0xek+rToq9azE7mOUHU5eF8PxgBcXs6LrJk=";
   };
 
   vendorHash = null;
