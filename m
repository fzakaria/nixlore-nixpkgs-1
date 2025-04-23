From: "Katherine Jamison" <axertheaxe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxKernel.kernels.linux_zen: 6.14.1-zen1 -> 6.14.3-zen1
Date: Wed, 23 Apr 2025 10:10:56 +0000
Message-ID: <401091.patch.9909bf4720e4@nixpkgs.nixlore.dev>
In-Reply-To: <401091@nixpkgs.nixlore.dev>
References: <401091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401091/commits/9909bf4720e4a00f9c88f7e5f62e60184d7fa71a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1eaa411e3dd3b96da2407e5be0ddfc69cc9c5f39)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index b785811a7cfd..4446cca2e5bd 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -12,9 +12,9 @@ let
   variants = {
     # ./update-zen.py zen
     zen = {
-      version = "6.14.1"; # zen
+      version = "6.14.3"; # zen
       suffix = "zen1"; # zen
-      sha256 = "07fif9yj33lidp7dp8r66bsqyyh6fckjb3nhxynaikgb17hx9w5b"; # zen
+      sha256 = "17r4gmxbgs0aizlp35pdq515ag50zc3q20fxapbya4yp5qs6ncz0"; # zen
       isLqx = false;
     };
     # ./update-zen.py lqx
