From: "Yvan da Silva" <yvan@yakika.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bento: 1.5.1 -> 1.5.2
Date: Thu, 13 Mar 2025 17:01:19 +0000
Message-ID: <389557.patch.6eed320b06c6@nixpkgs.nixlore.dev>
In-Reply-To: <389557@nixpkgs.nixlore.dev>
References: <389557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389557/commits/6eed320b06c6c80dd1a3f3f7756972ecdb8a6dbb
X-GitHub-Login: YvanDaSilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bento/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bento/package.nix b/pkgs/by-name/be/bento/package.nix
index 190992f8963f..722e4a5a8188 100644
--- a/pkgs/by-name/be/bento/package.nix
+++ b/pkgs/by-name/be/bento/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule rec {
   pname = "bento";
-  version = "1.5.1";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "warpstreamlabs";
     repo = "bento";
     tag = "v${version}";
-    hash = "sha256-l+XQAcLIL37UBvV++0U3vlPZaz53K+/grRBOZqCcbPM=";
+    hash = "sha256-ufRC/xVuSnoN+dHeiQZ2k2T8mYxz576l1n+y3Y3TMEY=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-lWg3wX+iS+RXH00kngNGGb7/93iAHiFzGjuyp+KSfco=";
+  vendorHash = "sha256-FRaT+TeH6+0RzvCwPd0e+2a6i85GTPARS2H49zYVwk4=";
 
   subPackages = [
     "cmd/bento"
