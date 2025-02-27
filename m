From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libguestfs: nixfmt
Date: Thu, 27 Feb 2025 10:15:52 +0000
Message-ID: <385519.patch.9600480a2f12@nixpkgs.nixlore.dev>
In-Reply-To: <385519@nixpkgs.nixlore.dev>
References: <385519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385519/commits/9600480a2f1249c37fa0c3cc3fc53c1503efad74
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libguestfs/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index 5b65a49cff20..a8285960a55a 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -47,11 +47,10 @@ assert appliance == null || lib.isDerivation appliance;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libguestfs";
-
   version = "1.54.1";
 
   src = fetchurl {
-    url = "https://libguestfs.org/download/${lib.versions.majorMinor finalAttrs.version}-stable/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    url = "https://libguestfs.org/download/${lib.versions.majorMinor finalAttrs.version}-stable/libguestfs-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-bj/GrBkmdfe8KEClYbs2o209Wo36f4jqL1P4z2AqF34=";
   };
 
