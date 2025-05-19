From: "Katherine Jamison" <axertheaxe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxKernel.kernels.linux_zen: 6.14.6-zen1 -> 6.14.7-zen1
Date: Mon, 19 May 2025 12:31:43 +0000
Message-ID: <408703.patch.cec51a9563b5@nixpkgs.nixlore.dev>
In-Reply-To: <408703@nixpkgs.nixlore.dev>
References: <408703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408703/commits/cec51a9563b57c5ab3a70bc352daed9160bf9452
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b09a98d61f14718b4e2bc967024166a584a1c81)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 23f045464c69..10e8653a1b23 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -16,9 +16,9 @@ let
   variants = {
     # ./update-zen.py zen
     zen = {
-      version = "6.14.6"; # zen
+      version = "6.14.7"; # zen
       suffix = "zen1"; # zen
-      sha256 = "0qrx0c8bza9jj84ax209h3b9w2yn2sh122qj9ki77c8wgp6rwvrm"; # zen
+      sha256 = "04vcy71wjs6n1ahnva55i0czayn96w8qq0b0v0qymcq9lrbms2mr"; # zen
       isLqx = false;
     };
     # ./update-zen.py lqx
