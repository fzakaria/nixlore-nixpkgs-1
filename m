From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] Remove wrong comment
Date: Thu, 12 Dec 2024 08:39:40 +0000
Message-ID: <364509.patch.7ec3f81994a6@nixpkgs.nixlore.dev>
In-Reply-To: <364509@nixpkgs.nixlore.dev>
References: <364509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364509/commits/7ec3f81994a68c95baed4eea25be5f2ecaf2baa6
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index ac325c261466..e4331db76eab 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -586,7 +586,6 @@ let format' = format; in let
       mkdir $mountPoint
       mount $rootDisk $mountPoint
 
-      # Fix activation error (not related to PR)
       mkdir $mountPoint/run
       mount -t tmpfs -o "mode=755" none $mountPoint/run
       mkdir $mountPoint/run/current-system
