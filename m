From: "Jerry" <42114389+JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] linuxKernel.kernels.linux_lqx: 6.8.6-lqx2 -> 6.8.10-lqx1
Date: Mon, 10 Jun 2024 10:26:20 +0000
Message-ID: <318756.patch.0b12b6858865@nixpkgs.nixlore.dev>
In-Reply-To: <318756@nixpkgs.nixlore.dev>
References: <318756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318756/commits/0b12b6858865d03a97d8d27ec0cef3658a2f79fa
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84d5f56ad73bde560c45b12b0d7a2cf3b8fbb594)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 9e79f083b47d..900e4dcc48a5 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -11,9 +11,9 @@ let
   };
   # ./update-zen.py lqx
   lqxVariant = {
-    version = "6.8.6"; #lqx
-    suffix = "lqx2"; #lqx
-    sha256 = "0mxbl0h8s021m0ab12yy778qyhdlb5789qjbn66l8qxsw0dv4ags"; #lqx
+    version = "6.8.10"; #lqx
+    suffix = "lqx1"; #lqx
+    sha256 = "1j1n3r497wfdpichp38wqcg7sps3nymchdx41i7gq5nlnfwk290q"; #lqx
     isLqx = true;
   };
   zenKernelsFor = { version, suffix, sha256, isLqx }: buildLinux (args // {
