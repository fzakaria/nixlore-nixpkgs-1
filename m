From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libguestfs: 1.54.0 -> 1.54.1
Date: Wed, 19 Feb 2025 00:53:01 +0000
Message-ID: <383216.patch.bafc5a22b41d@nixpkgs.nixlore.dev>
In-Reply-To: <383216@nixpkgs.nixlore.dev>
References: <383216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383216/commits/bafc5a22b41d85c3357d8b396f37827e7ef0f406
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libguestfs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index 78fc77e24737..5b65a49cff20 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -48,11 +48,11 @@ assert appliance == null || lib.isDerivation appliance;
 stdenv.mkDerivation (finalAttrs: {
   pname = "libguestfs";
 
-  version = "1.54.0";
+  version = "1.54.1";
 
   src = fetchurl {
     url = "https://libguestfs.org/download/${lib.versions.majorMinor finalAttrs.version}-stable/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-tK+g+P1YAgXqVUjUaLxuQ8O+y5leL2DmMmVSemMFQkY=";
+    sha256 = "sha256-bj/GrBkmdfe8KEClYbs2o209Wo36f4jqL1P4z2AqF34=";
   };
 
   strictDeps = true;
