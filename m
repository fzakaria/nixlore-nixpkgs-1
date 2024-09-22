From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxKernel.kernels.linux_zen: 6.10.9-zen1 -> 6.11-zen1; linuxKernel.kernels.linux_lqx: 6.10.9-lqx1 -> 6.10.11-lqx2
Date: Sun, 22 Sep 2024 20:36:05 +0000
Message-ID: <343798.patch.3f201af28288@nixpkgs.nixlore.dev>
In-Reply-To: <343798@nixpkgs.nixlore.dev>
References: <343798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343798/commits/3f201af28288b7a53bdaa120f66f6e3f5f6d17a2
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 113627e0fd5d..35ffb004c56d 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -5,16 +5,16 @@ let
   variants = {
     # ./update-zen.py zen
     zen = {
-      version = "6.10.9"; #zen
+      version = "6.11"; #zen
       suffix = "zen1"; #zen
-      sha256 = "199362jd1waqri6arb8sdfqrzjkdki5vis2z03cpp2blnbqva10b"; #zen
+      sha256 = "0lvqxw1j1zw0iw8z63pyhvf2gikx02lxd8frngyqj21lii0g05zc"; #zen
       isLqx = false;
     };
     # ./update-zen.py lqx
     lqx = {
-      version = "6.10.9"; #lqx
-      suffix = "lqx1"; #lqx
-      sha256 = "0y7r55iy7ylddv7yrlwkz7ps82j447a6m3khq2w4sfh8f0xy86p7"; #lqx
+      version = "6.10.11"; #lqx
+      suffix = "lqx2"; #lqx
+      sha256 = "1qrassy8js4ikhgdj7hvcsrznjsqx2yvh5xxpfw7jgkfspwg4w73"; #lqx
       isLqx = true;
     };
   };
