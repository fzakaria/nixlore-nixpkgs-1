From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs-autobackup: 3.2 -> 3.3
Date: Tue, 24 Dec 2024 19:18:02 +0000
Message-ID: <367985.patch.807024af2d63@nixpkgs.nixlore.dev>
In-Reply-To: <367985@nixpkgs.nixlore.dev>
References: <367985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367985/commits/807024af2d631cd98816dacd90a16a7a483d44c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zfs-autobackup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zf/zfs-autobackup/package.nix b/pkgs/by-name/zf/zfs-autobackup/package.nix
index 4ff4839a7aaa..cb5962321e37 100644
--- a/pkgs/by-name/zf/zfs-autobackup/package.nix
+++ b/pkgs/by-name/zf/zfs-autobackup/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "zfs-autobackup";
-  version = "3.2";
+  version = "3.3";
 
   src = fetchPypi {
     inherit version;
     pname = "zfs_autobackup";
-    hash = "sha256-rvtY7fsn2K2hueAsQkaPXcwxUAgE8j+GsQFF3eJKG2o=";
+    hash = "sha256-nAc1mdrtIEmUS0uMqOdvV07xP02MFj6F5uCTiCXtnMs=";
   };
 
   propagatedBuildInputs = with python3Packages; [ colorama ];
