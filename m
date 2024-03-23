From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/30] blahtexml: update homepage
Date: Sat, 23 Mar 2024 20:46:58 +0000
Message-ID: <298443.patch.45523010feb1@nixpkgs.nixlore.dev>
In-Reply-To: <298443@nixpkgs.nixlore.dev>
References: <298443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298443/commits/45523010feb1cb67e027bfeab5882e84dfb1157a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/blahtexml/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/blahtexml/default.nix b/pkgs/tools/typesetting/tex/blahtexml/default.nix
index fb7605924023..128fb6099b1c 100644
--- a/pkgs/tools/typesetting/tex/blahtexml/default.nix
+++ b/pkgs/tools/typesetting/tex/blahtexml/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "http://gva.noekeon.org/blahtexml/";
+    homepage = "https://gva.noekeon.org/blahtexml/";
     description = "A TeX to MathML converter";
     longDescription = ''
       Blahtex is a program written in C++, which converts an equation given in
