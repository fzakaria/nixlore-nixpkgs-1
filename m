From: "Katherine Jamison" <axertheaxe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] linuxKernel.kernels.linux_zen: 6.13.4-zen1 -> 6.13.5-zen1
Date: Mon, 28 Apr 2025 17:24:39 +0000
Message-ID: <402581.patch.06d2f2ec67d6@nixpkgs.nixlore.dev>
In-Reply-To: <402581@nixpkgs.nixlore.dev>
References: <402581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402581/commits/06d2f2ec67d6a2feefaf4015ff5cd5f83099abad
X-GitHub-Login: nani8ot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fdf74128b08d956da0e6a56d05687ddd6f4e4766)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 49ad32dcf3d8..ae72d1b40046 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -12,9 +12,9 @@ let
   variants = {
     # ./update-zen.py zen
     zen = {
-      version = "6.13.4"; # zen
+      version = "6.13.5"; # zen
       suffix = "zen1"; # zen
-      sha256 = "04dnc6k15jslwbpk1fiayh730nd9rbz9sdwj1qabihc5lqz735f5"; # zen
+      sha256 = "1m9lmshvc6mbiplfhrkk03vixkr2mdk09v2j5wsw1gfls9avrf2q"; # zen
       isLqx = false;
     };
     # ./update-zen.py lqx
