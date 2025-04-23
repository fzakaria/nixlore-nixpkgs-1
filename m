From: "Katherine Jamison" <axertheaxe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxKernel.kernels.linux_lqx: 6.14.0-lqx1 -> 6.14.1-lqx1
Date: Wed, 23 Apr 2025 09:55:33 +0000
Message-ID: <401087.patch.52ac6689deb3@nixpkgs.nixlore.dev>
In-Reply-To: <401087@nixpkgs.nixlore.dev>
References: <401087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401087/commits/52ac6689deb308cfca02dd89314e93a9662e030e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 77f706014febbc463e9627a1af5f199c72564514)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 76ee03a3e3c6..b785811a7cfd 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -19,9 +19,9 @@ let
     };
     # ./update-zen.py lqx
     lqx = {
-      version = "6.14.0"; # lqx
+      version = "6.14.1"; # lqx
       suffix = "lqx1"; # lqx
-      sha256 = "1py2zg8wr5azr88ixm04v3nvlfihk7iimzc7sdjgz2mb0ji5kxjc"; # lqx
+      sha256 = "0gga9xrdp9q5jdzl3mjbx140wnwxibavvvdgxvqz9f2g3f20d69y"; # lqx
       isLqx = true;
     };
   };
