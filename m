From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf4: fix typo that breaks toggling netcdf support
Date: Wed, 06 Nov 2024 09:42:55 +0000
Message-ID: <353979.patch.c410fc65964e@nixpkgs.nixlore.dev>
In-Reply-To: <353979@nixpkgs.nixlore.dev>
References: <353979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353979/commits/c410fc65964ef9bd656e92058d815f939c5db887
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hdf4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
index c57b6f19b71f..ca839a6bea34 100644
--- a/pkgs/tools/misc/hdf4/default.nix
+++ b/pkgs/tools/misc/hdf4/default.nix
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "HDF4_BUILD_WITH_INSTALL_NAME" false)
       (lib.cmakeBool "HDF4_ENABLE_JPEG_LIB_SUPPORT" true)
       (lib.cmakeBool "HDF4_ENABLE_Z_LIB_SUPPORT" true)
-      (lib.cmakeBool "HDF4_ENABLE_NETCD" netcdfSupport)
+      (lib.cmakeBool "HDF4_ENABLE_NETCDF" netcdfSupport)
       (lib.cmakeBool "HDF4_BUILD_FORTRAN" fortranSupport)
       (lib.cmakeBool "HDF4_ENABLE_SZIP_SUPPORT" szipSupport)
       (lib.cmakeBool "HDF4_ENABLE_SZIP_ENCODING" szipSupport)
