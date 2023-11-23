From: "Joshua Bailey" <joshua.e.bailey1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "Update server.nix"
Date: Thu, 23 Nov 2023 17:45:52 +0000
Message-ID: <269470.patch.106163df3e8d@nixpkgs.nixlore.dev>
In-Reply-To: <269470@nixpkgs.nixlore.dev>
References: <269470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269470/commits/106163df3e8da1411d41b311c02a13200250dea6
X-GitHub-Login: jbae-89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 006909d617206702bdbbe389be28c5582d1fdb3e.
---
 pkgs/applications/office/trilium/server.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/trilium/server.nix b/pkgs/applications/office/trilium/server.nix
index a2b6a3338395..64ba568e276c 100644
--- a/pkgs/applications/office/trilium/server.nix
+++ b/pkgs/applications/office/trilium/server.nix
@@ -3,8 +3,8 @@
 
 let
   serverSource.url = "https://github.com/zadam/trilium/releases/download/v${version}/trilium-linux-x64-server-${version}.tar.xz";
-  serverSource.sha256 = "0vip61c24n9d6bnpcgg9dwxc604xigmi1ayvm1mmlgah1fk56swg";
-  version = "0.62.2";
+  serverSource.sha256 = "0l49jnsgbzppc2sfh4fykidl0skzlc2kbgsyz0dcnh9g2i562fq9";
+  version = "0.61.14";
 in stdenv.mkDerivation {
   pname = "trilium-server";
   inherit version;
