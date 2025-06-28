From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lndinit: 0.1.22-beta -> 0.1.26-beta
Date: Sat, 28 Jun 2025 15:49:08 +0000
Message-ID: <420785.patch.b6fb23fae7d2@nixpkgs.nixlore.dev>
In-Reply-To: <420785@nixpkgs.nixlore.dev>
References: <420785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420785/commits/b6fb23fae7d291b826c39e6924f4f62e9fcfc530
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lndinit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ln/lndinit/package.nix b/pkgs/by-name/ln/lndinit/package.nix
index 183465512d6f..d82b55be7ed1 100644
--- a/pkgs/by-name/ln/lndinit/package.nix
+++ b/pkgs/by-name/ln/lndinit/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule rec {
   pname = "lndinit";
-  version = "0.1.22-beta";
+  version = "0.1.26-beta";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "lndinit";
     rev = "v${version}";
-    hash = "sha256-KXCObRUhXTEeb48hnQYrnb55g+nJomr52IIVpFDn+nY=";
+    hash = "sha256-Mqb7dclVQWiQCRO42ama3c5Gn3ZREK8HsjOJSk6Iguw=";
   };
 
-  vendorHash = "sha256-peyLhDEH9DKHAQfxVCvv92DErHjidA3DSjpN357Px6M=";
+  vendorHash = "sha256-ZmggWcI8RsWV17o8yfimbuIDDr7s15rdQFETTyj+83c=";
 
   subPackages = [ "." ];
 
