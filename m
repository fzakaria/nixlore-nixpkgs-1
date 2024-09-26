From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_24: 2.24.7 -> 2.24.8
Date: Thu, 26 Sep 2024 10:42:44 +0000
Message-ID: <344621.patch.c2efe8d73d2b@nixpkgs.nixlore.dev>
In-Reply-To: <344621@nixpkgs.nixlore.dev>
References: <344621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344621/commits/c2efe8d73d2bd5a88286d9e6c7ca295730776a5c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contains a couple of scary sounding fixes:

> builtin:fetchurl: Enable TLS verification
> Ensure error messages don't leak private key

(cherry picked from commit 4e9b90969a4e1d1a99a02dbb20ca8b1b48023de9)
---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 5c887f18a0a9..f404da86dada 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -209,8 +209,8 @@ in lib.makeExtensible (self: ({
   };
 
   nix_2_24 = (common {
-    version = "2.24.7";
-    hash = "sha256-NAyc5MR/T70umcSeMv7y3AVt00ZkmDXGm7LfYKTONfE=";
+    version = "2.24.8";
+    hash = "sha256-YPJA0stZucs13Y2DQr3JIL6JfakP//LDbYXNhic/rKk=";
     self_attribute_name = "nix_2_24";
   }).override (lib.optionalAttrs (stdenv.isDarwin && stdenv.isx86_64) {
     # Fix the following error with the default x86_64-darwin SDK:
