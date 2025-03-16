From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnetcdf: mark supported on darwin
Date: Sun, 16 Mar 2025 00:16:01 +0000
Message-ID: <390257.patch.8dad96bacd1c@nixpkgs.nixlore.dev>
In-Reply-To: <390257@nixpkgs.nixlore.dev>
References: <390257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390257/commits/8dad96bacd1c41e81841096ae9974c9c2fb95f5c
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pnetcdf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pn/pnetcdf/package.nix b/pkgs/by-name/pn/pnetcdf/package.nix
index 53fa55aaad50..fc75a96cab44 100644
--- a/pkgs/by-name/pn/pnetcdf/package.nix
+++ b/pkgs/by-name/pn/pnetcdf/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
       unicode-30
     ];
     description = "Parallel I/O Library for NetCDF File Access";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ qbisi ];
   };
 })
