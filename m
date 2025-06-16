From: "Yann Hamdaoui" <yann.hamdaoui@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nickel: disable nix feature by default
Date: Mon, 16 Jun 2025 13:01:20 +0000
Message-ID: <417245.patch.1713262d28c8@nixpkgs.nixlore.dev>
In-Reply-To: <417245@nixpkgs.nixlore.dev>
References: <417245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417245/commits/1713262d28c814f3f01bb461718d1534fbdc82c3
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/tweag/nickel/issues/2284
---
 pkgs/by-name/ni/nickel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
index c60a028d5388..e9ce620603ef 100644
--- a/pkgs/by-name/ni/nickel/package.nix
+++ b/pkgs/by-name/ni/nickel/package.nix
@@ -9,7 +9,7 @@
   pkg-config,
   nixVersions,
   nix-update-script,
-  enableNixImport ? true,
+  enableNixImport ? false,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
