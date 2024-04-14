From: "Jerry Starke" <42114389+JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] linuxKernel.kernels.linux_lqx: 6.6.8-lqx1 -> 6.6.8-lqx2
Date: Sun, 14 Apr 2024 13:01:10 +0000
Message-ID: <304021.patch.8a6376989a72@nixpkgs.nixlore.dev>
In-Reply-To: <304021@nixpkgs.nixlore.dev>
References: <304021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304021/commits/8a6376989a72678d05a2f7425d62f69840eab3d3
X-GitHub-Login: nanachi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index ce64711dac42..658dc4a193c3 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -12,8 +12,8 @@ let
   # ./update-zen.py lqx
   lqxVariant = {
     version = "6.6.8"; #lqx
-    suffix = "lqx1"; #lqx
-    sha256 = "04ix6mifnwg1flk2mnjxsajg227svwazhyi8r2h6xwbg0sy80qps"; #lqx
+    suffix = "lqx2"; #lqx
+    sha256 = "1hb6g657ivpnyqw6xsd6b09kwlh4vv11wv68ydcmsd5cg6qmv2zy"; #lqx
     isLqx = true;
   };
   zenKernelsFor = { version, suffix, sha256, isLqx }: buildLinux (args // {
