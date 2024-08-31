From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph.tests: Fix maintainer eval
Date: Sat, 31 Aug 2024 13:21:32 +0000
Message-ID: <338619.patch.def05db01841@nixpkgs.nixlore.dev>
In-Reply-To: <338619@nixpkgs.nixlore.dev>
References: <338619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338619/commits/def05db01841134388a38fe55d9f1951e9bbff0e
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ceph-single-node-bluestore-dmcrypt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix b/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix
index 89976b65a774..3c6f0e59fe41 100644
--- a/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix
+++ b/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix
@@ -17,7 +17,7 @@ import ./make-test-python.nix (
   {
     name = "basic-single-node-ceph-cluster-bluestore-dmcrypt";
     meta = with pkgs.lib.maintainers; {
-      maintainers = [ benaryorg nh2 ];
+      maintainers = [ nh2 ];
     };
 
     nodes = {
