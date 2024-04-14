From: "Jerry Starke" <42114389+JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] linuxKernel.kernels.linux_lqx: 6.7.2-lqx1 -> 6.7.2-lqx2
Date: Sun, 14 Apr 2024 13:01:25 +0000
Message-ID: <304021.patch.6d51f8c5f609@nixpkgs.nixlore.dev>
In-Reply-To: <304021@nixpkgs.nixlore.dev>
References: <304021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304021/commits/6d51f8c5f6099e00f52b8246f11dee374d23fb38
X-GitHub-Login: nanachi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index f74066d69042..7a3beba7db33 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -12,8 +12,8 @@ let
   # ./update-zen.py lqx
   lqxVariant = {
     version = "6.7.2"; #lqx
-    suffix = "lqx1"; #lqx
-    sha256 = "0qn401dgcx3488k8kndcyyf5qjwxn7nd7rnyzbm0rkgvvbnzmdv1"; #lqx
+    suffix = "lqx2"; #lqx
+    sha256 = "0w82k39rqps8xwxnp87b16nfh4nmiys8532vrc8akjl1ffj68bqd"; #lqx
     isLqx = true;
   };
   zenKernelsFor = { version, suffix, sha256, isLqx }: buildLinux (args // {
