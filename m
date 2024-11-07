From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] libchewing: build on all platforms
Date: Thu, 07 Nov 2024 12:24:02 +0000
Message-ID: <354218.patch.01413d0f89c2@nixpkgs.nixlore.dev>
In-Reply-To: <354218@nixpkgs.nixlore.dev>
References: <354218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354218/commits/01413d0f89c26e2b9c5e3cf712d36eb80f905f6c
X-GitHub-Login: yadokani389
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
