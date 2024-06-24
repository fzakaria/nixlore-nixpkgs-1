From: "zxexz" <eric@genhealth.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] oh, it's actually 12.2
Date: Mon, 24 Jun 2024 01:26:57 +0000
Message-ID: <322075.patch.0b6f2f591f6f@nixpkgs.nixlore.dev>
In-Reply-To: <322075@nixpkgs.nixlore.dev>
References: <322075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322075/commits/0b6f2f591f6fc6416a6a1a6d3f905f9488ab7d68
X-GitHub-Login: zxexz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 23ba425d74b2..0bd9f9ee7556 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7060,7 +7060,7 @@ with pkgs;
   cudaPackages_12_3 = callPackage ./cuda-packages.nix { cudaVersion = "12.3"; };
   cudaPackages_12_4 = callPackage ./cuda-packages.nix { cudaVersion = "12.4"; };
   cudaPackages_12_5 = callPackage ./cuda-packages.nix { cudaVersion = "12.5"; };
-  cudaPackages_12 = cudaPackages_12_3; # Latest supported by cudnn
+  cudaPackages_12 = cudaPackages_12_2; # Latest supported by cudnn
 
   cudaPackages = recurseIntoAttrs cudaPackages_12;
 
