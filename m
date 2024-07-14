From: "summersamara" <summersamara@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] Hardcode version in package url as version attribute doesn't work
Date: Sun, 14 Jul 2024 18:27:48 +0000
Message-ID: <327172.patch.ac305d692065@nixpkgs.nixlore.dev>
In-Reply-To: <327172@nixpkgs.nixlore.dev>
References: <327172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327172/commits/ac305d6920651ad456e0b17f25aa916012cad95a
X-GitHub-Login: summersamara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reverts https://github.com/NixOS/nixpkgs/pull/327172/commits/dd5fda8f0b8c3fae4bd3cf7898759e377f8f0fe5
---
 pkgs/by-name/vi/visual-hexdiff/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/visual-hexdiff/package.nix b/pkgs/by-name/vi/visual-hexdiff/package.nix
index af4b81f8a5e8..34474f73f128 100644
--- a/pkgs/by-name/vi/visual-hexdiff/package.nix
+++ b/pkgs/by-name/vi/visual-hexdiff/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
   version = "0.0.53";
 
   src = fetchurl {
-    url = "mirror://ubuntu/pool/universe/h/hexdiff/hexdiff_${version}.orig.tar.gz";
+    url = "mirror://ubuntu/pool/universe/h/hexdiff/hexdiff_0.0.53.orig.tar.gz";
     hash = "sha256-M1bmkW63pHlfl9zNWEq0EGN1rpVGo+BTUKM9ot4HWqo=";
   };
   postPatch = ''
