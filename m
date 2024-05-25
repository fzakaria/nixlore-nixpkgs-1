From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] libchewing: build on all platforms
Date: Sat, 25 May 2024 09:07:10 +0000
Message-ID: <314538.patch.e3835b2a2eb4@nixpkgs.nixlore.dev>
In-Reply-To: <314538@nixpkgs.nixlore.dev>
References: <314538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314538/commits/e3835b2a2eb4b4452b6156074875ce46db4b31df
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream has documented the MacOS and Windows build process years
ago. It therefore makes sense to remove the Linux-only platform
specification.
---
 pkgs/by-name/li/libchewing/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libchewing/package.nix b/pkgs/by-name/li/libchewing/package.nix
index a4d5c57826a7..5fe2d1090e8a 100644
--- a/pkgs/by-name/li/libchewing/package.nix
+++ b/pkgs/by-name/li/libchewing/package.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
       ericsagnes
       ShamrockLee
     ];
-    platforms = platforms.linux;
+    platforms = platforms.all;
   };
 })
