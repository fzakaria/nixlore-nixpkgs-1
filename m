From: "Arsalan" <khalidarsalan106@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxKernel.kernels.linux_zen: 6.11.5-zen1 -> v6.12.1-zen1
Date: Wed, 04 Dec 2024 10:55:48 +0000
Message-ID: <361727.patch.b98ccf3dd2f5@nixpkgs.nixlore.dev>
In-Reply-To: <361727@nixpkgs.nixlore.dev>
References: <361727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361727/commits/b98ccf3dd2f5c1641f84157bc5303bffdbc6993a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4fef32823db684e164c3194549676b1864d0ff04)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index f4eda83e6f64..876b622f2562 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -5,9 +5,9 @@ let
   variants = {
     # ./update-zen.py zen
     zen = {
-      version = "6.11.5"; #zen
+      version = "6.12.1"; #zen
       suffix = "zen1"; #zen
-      sha256 = "1w342k54ns6rwkk13l9f7h0qzikn6hbnb2ydxyqalrmll8n2g237"; #zen
+      sha256 = "18aws41zlayv4xd6489jzrhr8b3kwmrx2q1b50g67v4rsp02sb4p"; #zen
       isLqx = false;
     };
     # ./update-zen.py lqx
