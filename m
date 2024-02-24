From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.saturn_lockfree: 0.4.0 -> 0.4.1
Date: Sat, 24 Feb 2024 12:56:52 +0000
Message-ID: <291135.patch.67f7aa33b327@nixpkgs.nixlore.dev>
In-Reply-To: <291135@nixpkgs.nixlore.dev>
References: <291135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291135/commits/67f7aa33b3279cd6f812ad58edde08d2edd8d266
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/saturn/lockfree.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/saturn/lockfree.nix b/pkgs/development/ocaml-modules/saturn/lockfree.nix
index 42858626e58d..4cdeb1c854cf 100644
--- a/pkgs/development/ocaml-modules/saturn/lockfree.nix
+++ b/pkgs/development/ocaml-modules/saturn/lockfree.nix
@@ -4,13 +4,13 @@
 
 buildDunePackage rec {
   pname = "saturn_lockfree";
-  version = "0.4.0";
+  version = "0.4.1";
 
   minimalOCamlVersion = "4.12";
 
   src = fetchurl {
     url = "https://github.com/ocaml-multicore/saturn/releases/download/${version}/saturn-${version}.tbz";
-    hash = "sha256-fHvslaJwVbQaqDVA/MHGqHybetYbxRGlMrhgXqM3iPs=";
+    hash = "sha256-tO1aqRGocuogHtE6MYPAMxv5jxbkYjCpttHRxUUpDr0=";
   };
 
   propagatedBuildInputs = [ domain_shims ];
