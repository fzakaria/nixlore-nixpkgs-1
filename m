From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cpm-cmake: Add pandapip1 to maintainers list
Date: Sat, 09 Nov 2024 01:10:13 +0000
Message-ID: <354654.patch.ba62c1d84992@nixpkgs.nixlore.dev>
In-Reply-To: <354654@nixpkgs.nixlore.dev>
References: <354654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354654/commits/ba62c1d84992ffb0f04fecfa19b88db79d6fea20
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpm-cmake/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cp/cpm-cmake/package.nix b/pkgs/by-name/cp/cpm-cmake/package.nix
index 12920d3aa924..081c7daa3568 100644
--- a/pkgs/by-name/cp/cpm-cmake/package.nix
+++ b/pkgs/by-name/cp/cpm-cmake/package.nix
@@ -42,7 +42,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       simple API and more.
     '';
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = with maintainers; [ pandapip1 ];
     platforms = platforms.all;
   };
 })
