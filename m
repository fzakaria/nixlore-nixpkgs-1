From: "Katherine Jamison" <axertheaxe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxKernel.kernels.linux_lqx: 6.14.6-lqx1 -> 6.14.7-lqx1
Date: Mon, 19 May 2025 12:31:33 +0000
Message-ID: <408702.patch.48435eb30725@nixpkgs.nixlore.dev>
In-Reply-To: <408702@nixpkgs.nixlore.dev>
References: <408702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408702/commits/48435eb30725a2d1027190e7bd0de7c06c76db2e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 190577598af2ee3e00ca35697f8fd8562130d28d)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 0dc474514e0a..de3cf27bfdd3 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -19,9 +19,9 @@ let
     };
     # ./update-zen.py lqx
     lqx = {
-      version = "6.14.6"; # lqx
+      version = "6.14.7"; # lqx
       suffix = "lqx1"; # lqx
-      sha256 = "0l2k4c1jv167dxx99r62anb1jwp4hz698z6ysdaagary103x8wk3"; # lqx
+      sha256 = "0in1ymvnac9kic974r5sqkk730fm71d49q0cgzk7lj1ykd9jzxpp"; # lqx
       isLqx = true;
     };
   };
