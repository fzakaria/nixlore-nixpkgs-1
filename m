From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tun2proxy: 0.7.4 -> 0.7.6
Date: Fri, 14 Mar 2025 16:20:42 +0000
Message-ID: <389863.patch.debf62c4f1de@nixpkgs.nixlore.dev>
In-Reply-To: <389863@nixpkgs.nixlore.dev>
References: <389863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389863/commits/debf62c4f1de7a71d383914ae6aaaa6fff632903
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tun2proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tun2proxy/package.nix b/pkgs/by-name/tu/tun2proxy/package.nix
index 8cf8dd8224cc..34bfb7c2ef52 100644
--- a/pkgs/by-name/tu/tun2proxy/package.nix
+++ b/pkgs/by-name/tu/tun2proxy/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "tun2proxy";
-  version = "0.7.4";
+  version = "0.7.6";
 
   src = fetchCrate {
     pname = "tun2proxy";
     inherit version;
-    hash = "sha256-ccFaFeTqgkDYuMssxOaWHW2oWgbdacyj6k8qF42OzM8=";
+    hash = "sha256-hAZZ9pSoIgAb4JYhi9mGHMD4CIjnxVJU00PDsQe6OLY=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-XqiSVndG6Ep8wifgkAILBbKnljeZNehSL8UTf5I9vEU=";
+  cargoHash = "sha256-A/hBV/koIR7gLIZVCoaRk5DI11NZ5HI+xn6qkU+fxaI=";
 
   meta = {
     homepage = "https://github.com/tun2proxy/tun2proxy";
