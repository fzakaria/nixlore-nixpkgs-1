From: "summersamara" <126388106+summersamara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] use attribute instead of hardcoded version in package url
Date: Sun, 14 Jul 2024 18:27:44 +0000
Message-ID: <327172.patch.dd5fda8f0b8c@nixpkgs.nixlore.dev>
In-Reply-To: <327172@nixpkgs.nixlore.dev>
References: <327172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327172/commits/dd5fda8f0b8c3fae4bd3cf7898759e377f8f0fe5
X-GitHub-Login: summersamara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/vi/visual-hexdiff/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/visual-hexdiff/package.nix b/pkgs/by-name/vi/visual-hexdiff/package.nix
index 862c2b05bd19..9bdbd693af29 100644
--- a/pkgs/by-name/vi/visual-hexdiff/package.nix
+++ b/pkgs/by-name/vi/visual-hexdiff/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
   version = "0.0.53";
 
   src = fetchurl {
-    url = "mirror://ubuntu/pool/universe/h/hexdiff/hexdiff_0.0.53.orig.tar.gz";
+    url = "mirror://ubuntu/pool/universe/h/hexdiff/hexdiff_${version}.orig.tar.gz";
     sha256 = "sha256-M1bmkW63pHlfl9zNWEq0EGN1rpVGo+BTUKM9ot4HWqo=";
   };
   postPatch = ''
