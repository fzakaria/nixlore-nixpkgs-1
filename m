From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.timedesc: 2.0.0 -> 3.1.0
Date: Wed, 24 Jul 2024 00:47:28 +0000
Message-ID: <329542.patch.11034aa69988@nixpkgs.nixlore.dev>
In-Reply-To: <329542@nixpkgs.nixlore.dev>
References: <329542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329542/commits/11034aa69988696ef1f1b302d9f64c1e516440d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/timedesc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/timedesc/default.nix b/pkgs/development/ocaml-modules/timedesc/default.nix
index b77f5af17b40..9acd69305bee 100644
--- a/pkgs/development/ocaml-modules/timedesc/default.nix
+++ b/pkgs/development/ocaml-modules/timedesc/default.nix
@@ -10,11 +10,11 @@
 
 buildDunePackage rec {
   pname = "timedesc";
-  version = "2.0.0";
+  version = "3.1.0";
 
   src = fetchurl {
     url = "https://github.com/daypack-dev/timere/releases/download/timedesc-${version}/timedesc-${version}.tar.gz";
-    hash = "sha256-NnnQpWOE1mt/F5lkWRPdDwpqXCUlcNi+Z5GE6YQQLK8=";
+    hash = "sha256-nEachJymJC8TP/Ha2rOFU3n09rxVlIZYmgQnYiNCiHE=";
   };
 
   sourceRoot = ".";
