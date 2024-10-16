From: "Jacob Freeman" <jacob@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tensorrt: fix cudnn version
Date: Wed, 16 Oct 2024 20:05:28 +0000
Message-ID: <349127.patch.ffd457a522bc@nixpkgs.nixlore.dev>
In-Reply-To: <349127@nixpkgs.nixlore.dev>
References: <349127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349127/commits/ffd457a522bc492d66449833a82d6062e5df5e07
X-GitHub-Login: freeman94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/tensorrt/releases.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/tensorrt/releases.nix b/pkgs/development/cuda-modules/tensorrt/releases.nix
index 976f8fab115b..e8c75b6ccdee 100644
--- a/pkgs/development/cuda-modules/tensorrt/releases.nix
+++ b/pkgs/development/cuda-modules/tensorrt/releases.nix
@@ -137,7 +137,7 @@
         version = "10.3.0.26";
         minCudaVersion = "12.0";
         maxCudaVersion = "12.5";
-        cudnnVersion = "8.9";
+        cudnnVersion = "9.3";
         filename = "TensorRT-10.3.0.26.Linux.x86_64-gnu.cuda-12.5.tar.gz";
         hash = "sha256-rf8c1avl2HATgGFyNR5Y/QJOW/D8YdSe9LhM047ZkIE=";
       }
