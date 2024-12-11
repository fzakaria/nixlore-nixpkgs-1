From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.hxd: 0.3.2 -> 0.3.3
Date: Wed, 11 Dec 2024 13:50:08 +0000
Message-ID: <364231.patch.b7e40ecd6499@nixpkgs.nixlore.dev>
In-Reply-To: <364231@nixpkgs.nixlore.dev>
References: <364231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364231/commits/b7e40ecd649948d17effac989ce54aadaa48af7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/hxd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/hxd/default.nix b/pkgs/development/ocaml-modules/hxd/default.nix
index 54ce87de99ee..d3a8ce7a85bd 100644
--- a/pkgs/development/ocaml-modules/hxd/default.nix
+++ b/pkgs/development/ocaml-modules/hxd/default.nix
@@ -5,13 +5,13 @@
 
 buildDunePackage rec {
   pname = "hxd";
-  version = "0.3.2";
+  version = "0.3.3";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/dinosaure/hxd/releases/download/v${version}/hxd-${version}.tbz";
-    sha256 = "a00290abb8538e79b32ddc22ed9b301b9806bc4c03eb1e5105b14af47dabec9f";
+    sha256 = "sha256-Tt4jUpal4qJZl3bIvOtIU8Fk735XNXCh7caKTAyQQz4=";
   };
 
   propagatedBuildInputs = lib.optional withLwt lwt;
