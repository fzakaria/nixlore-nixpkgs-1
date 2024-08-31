From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests/ceph: benaryorg as dmcrypt test maintainer
Date: Sat, 31 Aug 2024 16:58:47 +0000
Message-ID: <338657.patch.4105cdb44601@nixpkgs.nixlore.dev>
In-Reply-To: <338657@nixpkgs.nixlore.dev>
References: <338657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338657/commits/4105cdb44601289429f8c60d0eb6b19b626b4192
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: benaryorg <binary@benary.org>
---
 nixos/tests/ceph-single-node-bluestore-dmcrypt.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix b/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix
index 3c6f0e59fe41..13407f054931 100644
--- a/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix
+++ b/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix
@@ -16,8 +16,11 @@ import ./make-test-python.nix (
   in
   {
     name = "basic-single-node-ceph-cluster-bluestore-dmcrypt";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ nh2 ];
+    meta = {
+      maintainers = with lib.maintainers; [
+        benaryorg
+        nh2
+      ];
     };
 
     nodes = {
