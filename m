From: "Katherine Jamison" <axertheaxe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxKernel.kernels.linux_lqx: fix hash after upstream re-upload
Date: Tue, 04 Mar 2025 05:23:44 +0000
Message-ID: <386912.patch.c49852d57c91@nixpkgs.nixlore.dev>
In-Reply-To: <386912@nixpkgs.nixlore.dev>
References: <386912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386912/commits/c49852d57c91459eadf7abc8b702bba19e21dfc3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index f0482b1182e9..ff4337d96267 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -21,7 +21,7 @@ let
     lqx = {
       version = "6.13.5"; # lqx
       suffix = "lqx1"; # lqx
-      sha256 = "1qk6h4g91mn0l4c78jwsbhgprajd4yqm8gzzgh89rpm151kggs82"; # lqx
+      sha256 = "1bawcicv2qr5bm7zq5vhq6c1idvjlqxidbcv1wxbw9dkg6scffla"; # lqx
       isLqx = true;
     };
   };
