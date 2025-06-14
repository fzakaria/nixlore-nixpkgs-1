From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zfs_2_2: 2.2.7 -> 2.2.8
Date: Sat, 14 Jun 2025 03:03:14 +0000
Message-ID: <416579.patch.4d6f98ad204a@nixpkgs.nixlore.dev>
In-Reply-To: <416579@nixpkgs.nixlore.dev>
References: <416579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416579/commits/4d6f98ad204a63c3022ac28920f68fb113aa7a58
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openzfs/zfs/releases/tag/zfs-2.2.8
(cherry picked from commit 5a745565dc339818011b98e9026db4ab77d612aa)
---
 pkgs/os-specific/linux/zfs/2_2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/2_2.nix b/pkgs/os-specific/linux/zfs/2_2.nix
index d25270406218..c92b39de1746 100644
--- a/pkgs/os-specific/linux/zfs/2_2.nix
+++ b/pkgs/os-specific/linux/zfs/2_2.nix
@@ -10,10 +10,10 @@ callPackage ./generic.nix args {
   # this attribute is the correct one for this package.
   kernelModuleAttribute = "zfs_2_2";
   # check the release notes for compatible kernels
-  kernelCompatible = kernel: kernel.kernelOlder "6.13";
+  kernelCompatible = kernel: kernel.kernelOlder "6.16";
 
   # this package should point to the latest release.
-  version = "2.2.7";
+  version = "2.2.8";
 
   tests = {
     inherit (nixosTests.zfs) installer series_2_2;
@@ -24,5 +24,5 @@ callPackage ./generic.nix args {
     amarshall
   ];
 
-  hash = "sha256-nFOB0/7YK4e8ODoW9A+RQDkZHG/isp2EBOE48zTaMP4=";
+  hash = "sha256-ZYgC8L4iI9ewaC7rkMFSRAKeTWr72N5aRP98VLL4oqo=";
 }
