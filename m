From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_zfs=5Funstable:_2.2.3-unstable-2024-04-09_=E2=86=92?= =?utf-8?q?_2.2.3-unstable-2024-04-20?=
Date: Mon, 15 Apr 2024 04:08:38 +0000
Message-ID: <304174.patch.6f5c34cc8828@nixpkgs.nixlore.dev>
In-Reply-To: <304174@nixpkgs.nixlore.dev>
References: <304174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304174/commits/6f5c34cc8828ab93a283d79cf21cc1db66bd3ccb
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/unstable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
index c8db9c5c5df9..bf5950e40068 100644
--- a/pkgs/os-specific/linux/zfs/unstable.nix
+++ b/pkgs/os-specific/linux/zfs/unstable.nix
@@ -22,13 +22,13 @@ callPackage ./generic.nix args {
   # IMPORTANT: Always use a tagged release candidate or commits from the
   # zfs-<version>-staging branch, because this is tested by the OpenZFS
   # maintainers.
-  version = "2.2.3-unstable-2024-04-09";
-  rev = "28520cad2500b60ce8653e431990e33f77ff08f7";
+  version = "2.2.3-unstable-2024-04-20";
+  rev = "72e4996a54fe54b93bf1e667a5e60099375fe08f";
 
   isUnstable = true;
   tests = [
     nixosTests.zfs.unstable
   ];
 
-  hash = "sha256-lGoiTmCWOxqACSYY0WA0gN6CN/1FyYhSVHmtYC1Izhg=";
+  hash = "sha256-p3Nmq4mvamwwzeraTiWhYIZOLMLI+dA+QrgX6ow7xlQ=";
 }
