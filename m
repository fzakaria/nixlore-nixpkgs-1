From: "Ruby Iris Juric" <ruby@srxl.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] protoc-gen-js: Drop Sorixelle as maintainer
Date: Fri, 21 Jun 2024 13:26:38 +0000
Message-ID: <321510.patch.217129936b2d@nixpkgs.nixlore.dev>
In-Reply-To: <321510@nixpkgs.nixlore.dev>
References: <321510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321510/commits/217129936b2daf3bd351282cb8805e24b5faf911
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-js/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/protoc-gen-js/package.nix b/pkgs/by-name/pr/protoc-gen-js/package.nix
index 0df0cb62a83e..08fb3345fedc 100644
--- a/pkgs/by-name/pr/protoc-gen-js/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-js/package.nix
@@ -33,6 +33,6 @@ buildBazelPackage rec {
     platforms = platforms.linux ++ platforms.darwin;
     license = with licenses; [ asl20 bsd3 ];
     sourceProvenance = [ sourceTypes.fromSource ];
-    maintainers = with maintainers; [ Sorixelle ];
+    maintainers = [ ];
   };
 }
