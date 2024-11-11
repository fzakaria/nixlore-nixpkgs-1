From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs_unstable: 2.3.0-rc2 -> 2.3.0-rc3
Date: Mon, 11 Nov 2024 22:13:14 +0000
Message-ID: <355288.patch.003a6274ff02@nixpkgs.nixlore.dev>
In-Reply-To: <355288@nixpkgs.nixlore.dev>
References: <355288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355288/commits/003a6274ff02c782b2fcc9cdcfcc8604bc76a1e4
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openzfs/zfs/releases/tag/zfs-2.3.0-rc3
---
 pkgs/os-specific/linux/zfs/unstable.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
index 7590481b6efb..c60bb0e47f43 100644
--- a/pkgs/os-specific/linux/zfs/unstable.nix
+++ b/pkgs/os-specific/linux/zfs/unstable.nix
@@ -20,14 +20,14 @@ callPackage ./generic.nix args {
   # IMPORTANT: Always use a tagged release candidate or commits from the
   # zfs-<version>-staging branch, because this is tested by the OpenZFS
   # maintainers.
-  version = "2.3.0-rc2";
+  version = "2.3.0-rc3";
   # rev = "";
 
   tests = {
     inherit (nixosTests.zfs) unstable;
   };
 
-  hash = "sha256-/INlfiPpRm5JprcORzJJKyjpGIMY1LceY3yZ811uf2A=";
+  hash = "sha256-9s8Sb5+vksFsFI2Ra432QXexmbX3R17dzYzzLZviel0=";
 
   extraLongDescription = ''
     This is "unstable" ZFS, and will usually be a pre-release version of ZFS.
