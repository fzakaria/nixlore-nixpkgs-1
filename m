From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netscanner: 0.6.2 -> 0.6.3
Date: Mon, 24 Mar 2025 23:22:05 +0000
Message-ID: <392905.patch.d1fdebd3b12f@nixpkgs.nixlore.dev>
In-Reply-To: <392905@nixpkgs.nixlore.dev>
References: <392905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392905/commits/d1fdebd3b12f55029c397ed6bd2f4c1c634b596b
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Chleba/netscanner/compare/refs/tags/v0.6.2...v0.6.3

Changelog: https://github.com/Chleba/netscanner/releases/tag/v0.6.3
---
 pkgs/by-name/ne/netscanner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netscanner/package.nix b/pkgs/by-name/ne/netscanner/package.nix
index 4db8023245b9..1b0d5710b41e 100644
--- a/pkgs/by-name/ne/netscanner/package.nix
+++ b/pkgs/by-name/ne/netscanner/package.nix
@@ -7,7 +7,7 @@
 }:
 let
   pname = "netscanner";
-  version = "0.6.2";
+  version = "0.6.3";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage {
     owner = "Chleba";
     repo = "netscanner";
     tag = "v${version}";
-    hash = "sha256-/8UhnJ4ZPaJ+CQPCeKr1uH0Iw6A4/DARiSukK6+ZZeY=";
+    hash = "sha256-z39450ebIBHwdiC1FLF6v23la45ad5h5iupF6PAAjzc=";
   };
 
   useFetchCargoVendor = true;
