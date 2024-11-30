From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] fizz: remove unnecessary input
Date: Sat, 30 Nov 2024 14:18:47 +0000
Message-ID: <360437.patch.7935fdcfd4a5@nixpkgs.nixlore.dev>
In-Reply-To: <360437@nixpkgs.nixlore.dev>
References: <360437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360437/commits/7935fdcfd4a5c900f1d0120fc9efd3c438809167
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 74e329179b95b39fd04bb04c415d350c98488113)
(cherry picked from commit e9379b763eff3cbb93ddf6b3ec32481fb3e11352)
---
 pkgs/by-name/fi/fizz/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index 5a6579918d4e..c6711fe77d3e 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -15,7 +15,6 @@
   gflags,
   zlib,
   libevent,
-  libiberty,
   apple-sdk_11,
   darwinMinVersionHook,
 
@@ -46,7 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
       gflags
       zlib
       libevent
-      libiberty
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       apple-sdk_11
