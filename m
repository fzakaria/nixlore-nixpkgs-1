From: "Daniel Barter" <danielbarter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ceph: build broken with cython v3
Date: Sun, 07 Apr 2024 14:05:34 +0000
Message-ID: <302358.patch.5f6d80c27142@nixpkgs.nixlore.dev>
In-Reply-To: <302358@nixpkgs.nixlore.dev>
References: <302358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302358/commits/5f6d80c271428a9b4e9aa1d0026e21db788eb24a
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/ceph/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index 8f33527a56f4..d0369a23c711 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -270,7 +270,8 @@ let
     ceph-common
 
     # build time
-    cython
+    # currently, building with cython v3 is broken
+    cython_0
 
     # debian/control
     bcrypt
