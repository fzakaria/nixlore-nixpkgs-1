From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adif-multitool: 0.1.18 -> 0.1.20
Date: Sun, 16 Feb 2025 12:39:19 +0000
Message-ID: <382553.patch.5d56db666e33@nixpkgs.nixlore.dev>
In-Reply-To: <382553@nixpkgs.nixlore.dev>
References: <382553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382553/commits/5d56db666e332e976c46611017ec0c862b214bda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adif-multitool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adif-multitool/package.nix b/pkgs/by-name/ad/adif-multitool/package.nix
index 7713c4dd83af..97c676cc805e 100644
--- a/pkgs/by-name/ad/adif-multitool/package.nix
+++ b/pkgs/by-name/ad/adif-multitool/package.nix
@@ -5,7 +5,7 @@
 }:
 buildGoModule rec {
   pname = "adif-multitool";
-  version = "0.1.18";
+  version = "0.1.20";
 
   vendorHash = "sha256-U9BpTDHjUZicMjKeyxyM/eOxJeAY2DMQMHOEMiCeN/U=";
 
@@ -13,7 +13,7 @@ buildGoModule rec {
     owner = "flwyd";
     repo = "adif-multitool";
     rev = "v${version}";
-    hash = "sha256-GH35dcSjoOTaQiA4j9F5fbz3XStkjlKA0he7msaJHD8=";
+    hash = "sha256-qeAH8UTyEZn8As3wTjluONpjeT/5l9zicN5+8uwnbLo=";
   };
 
   meta = with lib; {
