From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.cuda.cudaPackages: add missing cuda versions
Date: Fri, 18 Apr 2025 10:28:59 +0000
Message-ID: <399707.patch.13dc729be7c9@nixpkgs.nixlore.dev>
In-Reply-To: <399707@nixpkgs.nixlore.dev>
References: <399707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399707/commits/13dc729be7c99c6b32961fb7348d50ecfb73f9d3
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cuda/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/test/cuda/default.nix b/pkgs/test/cuda/default.nix
index 02b72cdb83de..bfe5d1c909c1 100644
--- a/pkgs/test/cuda/default.nix
+++ b/pkgs/test/cuda/default.nix
@@ -19,6 +19,10 @@
   cudaPackages_12_1,
   cudaPackages_12_2,
   cudaPackages_12_3,
+  cudaPackages_12_4,
+  cudaPackages_12_5,
+  cudaPackages_12_6,
+  cudaPackages_12_8,
   cudaPackages_12,
 }@args:
 
