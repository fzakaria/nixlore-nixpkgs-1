From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adif-multitool: 0.1.15 -> 0.1.18
Date: Thu, 09 Jan 2025 23:28:37 +0000
Message-ID: <372507.patch.f40068d135bb@nixpkgs.nixlore.dev>
In-Reply-To: <372507@nixpkgs.nixlore.dev>
References: <372507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372507/commits/f40068d135bb384a6950c60d0633504bd7b2d5de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adif-multitool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adif-multitool/package.nix b/pkgs/by-name/ad/adif-multitool/package.nix
index 16a607c8ddd0..7713c4dd83af 100644
--- a/pkgs/by-name/ad/adif-multitool/package.nix
+++ b/pkgs/by-name/ad/adif-multitool/package.nix
@@ -5,15 +5,15 @@
 }:
 buildGoModule rec {
   pname = "adif-multitool";
-  version = "0.1.15";
+  version = "0.1.18";
 
-  vendorHash = "sha256-oyFL021J/cU+N+mQ6kW3vju39P/uGM6U58uqE9sxIOE=";
+  vendorHash = "sha256-U9BpTDHjUZicMjKeyxyM/eOxJeAY2DMQMHOEMiCeN/U=";
 
   src = fetchFromGitHub {
     owner = "flwyd";
     repo = "adif-multitool";
     rev = "v${version}";
-    hash = "sha256-zfJTEmjTomd2T/TkdNYZgIJBwx0PaByEkN/E2kgKHes=";
+    hash = "sha256-GH35dcSjoOTaQiA4j9F5fbz3XStkjlKA0he7msaJHD8=";
   };
 
   meta = with lib; {
