From: "merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxKernel.kernels.linux_zen: 6.13.1-zen1 -> 6.13.3-zen1
Date: Tue, 22 Apr 2025 11:39:40 +0000
Message-ID: <400822.patch.181026a5940a@nixpkgs.nixlore.dev>
In-Reply-To: <400822@nixpkgs.nixlore.dev>
References: <400822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400822/commits/181026a5940a991ad7f7c185dcc8c9b7cafc2c3b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cac79ca847f28319998791048c1c479fd6d6180e)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index b3c123022de9..9a65b450edf0 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -12,9 +12,9 @@ let
   variants = {
     # ./update-zen.py zen
     zen = {
-      version = "6.13.1"; # zen
+      version = "6.13.3"; # zen
       suffix = "zen1"; # zen
-      sha256 = "1n22hsjl77qby2s4wf9y6z3kbcw7yziiniv2x43xixgkl12ajvk5"; # zen
+      sha256 = "1z7zmvppdl77zn66lcf8fsrlsm56lz2xjimzwsc30vs8jgp91rq0"; # zen
       isLqx = false;
     };
     # ./update-zen.py lqx
