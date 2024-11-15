From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] fizz: remove unnecessary input
Date: Fri, 15 Nov 2024 16:38:05 +0000
Message-ID: <356219.patch.74e329179b95@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/74e329179b95b39fd04bb04c415d350c98488113
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
