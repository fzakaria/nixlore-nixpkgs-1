From: "Joshua Bailey" <joshua.e.bailey1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trilium-server: 0.61.14 -> 0.62.2
Date: Fri, 24 Nov 2023 14:55:20 +0000
Message-ID: <269659.patch.5ca6861e0a68@nixpkgs.nixlore.dev>
In-Reply-To: <269659@nixpkgs.nixlore.dev>
References: <269659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269659/commits/5ca6861e0a68fc5ac692087061356c0330f0cbfd
X-GitHub-Login: jbae-89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/trilium/server.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/trilium/server.nix b/pkgs/applications/office/trilium/server.nix
index 64ba568e276c..a2b6a3338395 100644
--- a/pkgs/applications/office/trilium/server.nix
+++ b/pkgs/applications/office/trilium/server.nix
@@ -3,8 +3,8 @@
 
 let
   serverSource.url = "https://github.com/zadam/trilium/releases/download/v${version}/trilium-linux-x64-server-${version}.tar.xz";
-  serverSource.sha256 = "0l49jnsgbzppc2sfh4fykidl0skzlc2kbgsyz0dcnh9g2i562fq9";
-  version = "0.61.14";
+  serverSource.sha256 = "0vip61c24n9d6bnpcgg9dwxc604xigmi1ayvm1mmlgah1fk56swg";
+  version = "0.62.2";
 in stdenv.mkDerivation {
   pname = "trilium-server";
   inherit version;
