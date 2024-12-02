From: "Arsalan" <khalidarsalan106@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxKernel.kernels.linux_lqx: 6.11.5-lqx1 -> v6.12.1-lqx1
Date: Mon, 02 Dec 2024 10:13:05 +0000
Message-ID: <361041.patch.c1d0a025aab8@nixpkgs.nixlore.dev>
In-Reply-To: <361041@nixpkgs.nixlore.dev>
References: <361041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361041/commits/c1d0a025aab8609c00258b163a9d9ac3498118ea
X-GitHub-Login: Arsalan2356
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 876b622f2562..47a8ac0151a8 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -12,9 +12,9 @@ let
     };
     # ./update-zen.py lqx
     lqx = {
-      version = "6.11.5"; #lqx
+      version = "6.12.1"; #lqx
       suffix = "lqx1"; #lqx
-      sha256 = "0ql7nw6sph4ai44n66c7l06aj4ibhdy45415yzgibin1jg9rqa6d"; #lqx
+      sha256 = "1q8rdghkgq0kn530pxncwsrfqlf3xfn4mdvxysdizyfn71vmrz8f"; #lqx
       isLqx = true;
     };
   };
