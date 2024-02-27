From: "NixOS" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tart: 2.7.2 -> 2.8.0
Date: Tue, 27 Feb 2024 21:01:30 +0000
Message-ID: <291920.patch.86da194f5e29@nixpkgs.nixlore.dev>
In-Reply-To: <291920@nixpkgs.nixlore.dev>
References: <291920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291920/commits/86da194f5e29fbe24b084e7171e7d3d7bc0bd196
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/tart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/tart/default.nix b/pkgs/applications/virtualization/tart/default.nix
index e8791404fb87..b5e4d96c1a61 100644
--- a/pkgs/applications/virtualization/tart/default.nix
+++ b/pkgs/applications/virtualization/tart/default.nix
@@ -10,11 +10,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tart";
-  version = "2.7.2";
+  version = "2.8.0";
 
   src = fetchurl {
       url = "https://github.com/cirruslabs/tart/releases/download/${finalAttrs.version}/tart-arm64.tar.gz";
-      hash = "sha256-Z/LZ8g1/FYT7Jh943tFxN8L5HeNf0CVz1VEJj+2fCd8=";
+      hash = "sha256-4+g1nW41bXNNKylx45RrcoBf0+fstpR7viy/vsmGheo=";
   };
   sourceRoot = ".";
 
