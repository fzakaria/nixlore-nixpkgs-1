From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] Point at Openmesh xnodepkgs repository instead of upstream nixpkgs
Date: Mon, 05 Aug 2024 04:07:26 +0000
Message-ID: <332392.patch.bf4956cf2f7a@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/bf4956cf2f7ab6aac6449e649d57575b799ba81a
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.lock | 17 +++++++++--------
 flake.nix  |  2 +-
 2 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/flake.lock b/flake.lock
index d3d22f527cc4..91db8e913e0c 100644
--- a/flake.lock
+++ b/flake.lock
@@ -52,17 +52,18 @@
     },
     "nixpkgs_2": {
       "locked": {
-        "lastModified": 1712222121,
-        "narHash": "sha256-8f3glF4uwsPlDvaKDRgXD9xGe4YoCH4jA8ICxy/NbCo=",
-        "owner": "NixOS",
-        "repo": "nixpkgs",
-        "rev": "23ff7d9dc4f3d553939e7bfe0d2667198f993536",
+        "lastModified": 1718771219,
+        "narHash": "sha256-pmjP5ePc1jz+Okona3HxD7AYT0wbrCwm9bXAlj08nDM=",
+        "owner": "openmesh-network",
+        "repo": "xnodepkgs",
+        "rev": "373929394f8f5fb03e84caabf7ffab10e318e299",
         "type": "github"
       },
       "original": {
-        "id": "nixpkgs",
-        "ref": "nixpkgs-unstable",
-        "type": "indirect"
+        "owner": "openmesh-network",
+        "ref": "dev",
+        "repo": "xnodepkgs",
+        "type": "github"
       }
     },
     "root": {
diff --git a/flake.nix b/flake.nix
index c631de1d585d..984a9e4aa4aa 100644
--- a/flake.nix
+++ b/flake.nix
@@ -1,7 +1,7 @@
 {
   description = "Xnode OS";
   inputs = {
-    nixpkgs.url = "flake:nixpkgs/nixpkgs-unstable";
+    nixpkgs.url = "github:openmesh-network/xnodepkgs/dev";
     nixos-generators.url = "github:nix-community/nixos-generators";
   };
   outputs = inputs:
