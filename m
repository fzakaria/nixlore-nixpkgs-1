From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] gpclient: remove explicit nettle dependency
Date: Sat, 12 Dec 2026 15:19:14 +0000
Message-ID: <601400.patch.be1584384cab@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/be1584384cabef23737aa1dac49cc63e594abb14
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpclient/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index 3fce0b521533..27ecda0585b1 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -24,7 +24,6 @@
   lz4,
   makeBinaryWrapper,
   net-tools,
-  nettle,
   nix-update-script,
   openresolv,
   openssl,
@@ -109,7 +108,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # used for vendored openconnect
     libxml2
     lz4
-    nettle
     openssl
     p11-kit
     zlib
