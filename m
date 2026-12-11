From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] container-structure-test: enable structuredAttrs
Date: Fri, 11 Dec 2026 20:39:08 +0000
Message-ID: <601020.patch.ee9c59f5bf61@nixpkgs.nixlore.dev>
In-Reply-To: <601020@nixpkgs.nixlore.dev>
References: <601020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601020/commits/ee9c59f5bf61c9769bd9261fcbf229c54732fad3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211203908.7oWV7lXzTu-GRvmbG-jfbkkbDw-Fg9iKNbuR-bQRfI0@z>

---
 pkgs/by-name/co/container-structure-test/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/container-structure-test/package.nix b/pkgs/by-name/co/container-structure-test/package.nix
index c42a61ab2304..200c0966759e 100644
--- a/pkgs/by-name/co/container-structure-test/package.nix
+++ b/pkgs/by-name/co/container-structure-test/package.nix
@@ -17,6 +17,7 @@ buildGoModule (finalAttrs: {
     sha256 = "sha256-iNJH5mrDRlwS4qry0OyT/MRlGjHbKjWZbppkbTX6ksI=";
   };
   vendorHash = "sha256-pBq76HJ+nluOMOs9nqBKp1mr1LuX2NERXo48g8ezE9k=";
+  __structuredAttrs = true;
 
   subPackages = [ "cmd/container-structure-test" ];
   ldflags = [
