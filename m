From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/filesystems/ceph/default.nix
Date: Sun, 07 Apr 2024 14:05:35 +0000
Message-ID: <302358.patch.a15db4f879ed@nixpkgs.nixlore.dev>
In-Reply-To: <302358@nixpkgs.nixlore.dev>
References: <302358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302358/commits/a15db4f879ed454a0c31427bddee4061b9cbb14b
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/ceph/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index d0369a23c711..6b01e22f6169 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -270,7 +270,6 @@ let
     ceph-common
 
     # build time
-    # currently, building with cython v3 is broken
     cython_0
 
     # debian/control
