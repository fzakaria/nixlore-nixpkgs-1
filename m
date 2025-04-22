From: "merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxKernel.kernels.linux_lqx: 6.12.10-lqx1 -> 6.12.14-lqx1
Date: Tue, 22 Apr 2025 11:39:41 +0000
Message-ID: <400822.patch.5c1740ca9070@nixpkgs.nixlore.dev>
In-Reply-To: <400822@nixpkgs.nixlore.dev>
References: <400822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400822/commits/5c1740ca907056c9d97522e60ff9301da75218fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

placeholder

(cherry picked from commit 0358fbb538ff8ea0c8cad3edb3c93a9611122dfd)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 9a65b450edf0..eebf9e51e36a 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -19,9 +19,9 @@ let
     };
     # ./update-zen.py lqx
     lqx = {
-      version = "6.12.10"; # lqx
+      version = "6.12.14"; # lqx
       suffix = "lqx1"; # lqx
-      sha256 = "0sg905xdyy9wmjqv6d8p5jr307j767wgk27gzxhq8dnb2dz2yg5v"; # lqx
+      sha256 = "097pg0qaqiy75fdgq92vhj4bxk19q3385x67dl4wclfkfrfn5fiv"; # lqx
       isLqx = true;
     };
   };
