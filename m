From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsr: 0.2.0 -> 1.0.0
Date: Fri, 20 Jun 2025 12:01:58 +0000
Message-ID: <418418.patch.b0554f202422@nixpkgs.nixlore.dev>
In-Reply-To: <418418@nixpkgs.nixlore.dev>
References: <418418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418418/commits/b0554f20242298cfd12de6f9478c976868c8b022
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://tangled.sh/@rockorager.dev/lsr/compare/v0.2.0...v1.0.0
---
 pkgs/by-name/ls/lsr/deps.nix    | 6 +++---
 pkgs/by-name/ls/lsr/package.nix | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ls/lsr/deps.nix b/pkgs/by-name/ls/lsr/deps.nix
index 95585b248791..bb1ffafaa753 100644
--- a/pkgs/by-name/ls/lsr/deps.nix
+++ b/pkgs/by-name/ls/lsr/deps.nix
@@ -8,11 +8,11 @@
 
 linkFarm "zig-packages" [
   {
-    name = "ourio-0.0.0-_s-z0asOAgAhpi7gSpLLvWGj_4XURez4W9TWN6SGs5BP";
+    name = "ourio-0.0.0-_s-z0dAWAgD3XNod2pTh0H8X-a3CjtpAwduh7jcgBz0G";
     path = fetchgit {
       url = "https://github.com/rockorager/ourio";
-      rev = "54c1a1ed8d0994636770e5185ecdb59fe6d8535e";
-      hash = "sha256-WnNfO51t3Qc5LmeDOB6MVrsaUWR41mGuwbO5t5sCtwE=";
+      rev = "ed8a67650e5dbb0a6dca811c9d769187e306ad94";
+      hash = "sha256-GbfZyzbjkVAcOECjQFWkDRw6QZr+kPXzadaI7xBSkig=";
     };
   }
   {
diff --git a/pkgs/by-name/ls/lsr/package.nix b/pkgs/by-name/ls/lsr/package.nix
index 798602921cc0..bbce9432aae4 100644
--- a/pkgs/by-name/ls/lsr/package.nix
+++ b/pkgs/by-name/ls/lsr/package.nix
@@ -13,7 +13,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lsr";
-  version = "0.2.0";
+  version = "1.0.0";
 
   src = fetchgit {
     url = "https://tangled.sh/@rockorager.dev/lsr";
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
       "src"
       "docs"
     ];
-    hash = "sha256-+5VHY02AHFtV405OGk5PR/2tl/3qDQHDrOUghZbx5ks=";
+    hash = "sha256-VeB0R/6h9FXSzBfx0IgpGlBz16zQScDSiU7ZvTD/Cds=";
   };
 
   postPatch = ''
