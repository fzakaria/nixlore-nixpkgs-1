From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zoekt: fix homepage url
Date: Fri, 10 May 2024 02:37:17 +0000
Message-ID: <310490.patch.2b0acf9ea953@nixpkgs.nixlore.dev>
In-Reply-To: <310490@nixpkgs.nixlore.dev>
References: <310490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310490/commits/2b0acf9ea953e139837374754d98396c66a80bca
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/zoekt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/zoekt/default.nix b/pkgs/tools/text/zoekt/default.nix
index 22059ebbf230..92046a12307b 100644
--- a/pkgs/tools/text/zoekt/default.nix
+++ b/pkgs/tools/text/zoekt/default.nix
@@ -27,7 +27,7 @@ buildGoModule {
 
   meta = with lib; {
     description = "Fast trigram based code search";
-    homepage = "https://github.com/google/zoekt";
+    homepage = "https://github.com/sourcegraph/zoekt";
     license = licenses.asl20;
     maintainers = [ ];
   };
