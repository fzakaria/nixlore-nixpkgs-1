From: "Quentin Smith" <quentin@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] openafs: CellServDB 2023-10-31 -> 2025-08-16
Date: Sun, 13 Jul 2025 06:34:49 +0000
Message-ID: <424753.patch.c51958d617b1@nixpkgs.nixlore.dev>
In-Reply-To: <424753@nixpkgs.nixlore.dev>
References: <424753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424753/commits/c51958d617b1aa95a79b95ea7de3676203eb479c
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openafs/cellservdb.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/openafs/cellservdb.nix b/pkgs/servers/openafs/cellservdb.nix
index 165a7e76d5c5..96956e1d2444 100644
--- a/pkgs/servers/openafs/cellservdb.nix
+++ b/pkgs/servers/openafs/cellservdb.nix
@@ -3,13 +3,13 @@
   lib,
 }:
 let
-  version = "2023-10-31";
+  version = "2025-08-16";
 in
 fetchurl {
   pname = "cellservdb";
   inherit version;
-  url = "http://dl.central.org/dl/cellservdb/CellServDB.${version}";
-  hash = "sha256-fuVHhTJI5FNwObBkAoTMZvZwVY4YEMTJX8fLpOVkQsU=";
+  url = "https://grand.central.org/dl/cellservdb/CellServDB.${version}";
+  hash = "sha256-Rb6DBb9to7x5ya2ywx+wTls2c9GQmV0v5z9rmZ78dDs=";
 
   meta = {
     description = "GRAND.CENTRAL.ORG Public CellServDB";
