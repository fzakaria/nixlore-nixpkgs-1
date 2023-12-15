From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxcd: 2.1.2 -> 2.2.0
Date: Fri, 15 Dec 2023 02:08:36 +0000
Message-ID: <274344.patch.7e5d4fc46759@nixpkgs.nixlore.dev>
In-Reply-To: <274344@nixpkgs.nixlore.dev>
References: <274344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274344/commits/7e5d4fc46759dd4d5fbd2aef70c38a6e502512bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/fluxcd/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/fluxcd/default.nix b/pkgs/applications/networking/cluster/fluxcd/default.nix
index 821921d418bf..cf4227f9e482 100644
--- a/pkgs/applications/networking/cluster/fluxcd/default.nix
+++ b/pkgs/applications/networking/cluster/fluxcd/default.nix
@@ -7,9 +7,9 @@
 }:
 
 let
-  version = "2.1.2";
-  sha256 = "1k47wjfyhkfn4v5cpfwfgb8ypcsiaml2cxwbwasis926wda37gzk";
-  manifestsSha256 = "1imwvm85p5m9s05vmjvqql2hbkrj4m5cy87212ghybaricklcx6a";
+  version = "2.2.0";
+  sha256 = "1cr7gbfm8sjayqi2rynm6n6ijz2153in1fwbpnp3hc52cs056kcz";
+  manifestsSha256 = "18zisbravbi1pa9bw8rp21ip29k0wjhc94i2j3vyq1w7v0b45f61";
 
   manifests = fetchzip {
     url =
@@ -29,7 +29,7 @@ in buildGoModule rec {
     inherit sha256;
   };
 
-  vendorHash = "sha256-4srEYBI/Qay9F0JxEIT0HyOtF29V9dzdB1ei4tZYJbs=";
+  vendorHash = "sha256-IJLachhOquToB4jYiv0r5+JNOoUGJSR4KWSzlS9m7/k=";
 
   postUnpack = ''
     cp -r ${manifests} source/cmd/flux/manifests
