From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guacamole-client: 1.5.5 -> 1.6.0
Date: Tue, 24 Jun 2025 00:30:47 +0000
Message-ID: <419410.patch.0cde186e0472@nixpkgs.nixlore.dev>
In-Reply-To: <419410@nixpkgs.nixlore.dev>
References: <419410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419410/commits/0cde186e047281c5d84a1cf3897be181e9a378c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guacamole-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guacamole-client/package.nix b/pkgs/by-name/gu/guacamole-client/package.nix
index 41af451583b3..e3d2ea9b51be 100644
--- a/pkgs/by-name/gu/guacamole-client/package.nix
+++ b/pkgs/by-name/gu/guacamole-client/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "guacamole-client";
-  version = "1.5.5";
+  version = "1.6.0";
 
   src = fetchurl {
     url = "mirror://apache/guacamole/${finalAttrs.version}/binary/guacamole-${finalAttrs.version}.war";
-    hash = "sha256-QmcwfzYAZjcj8kr5LVlumcg1lCUxUTUFKkLUUflSkgA=";
+    hash = "sha256-tBzrHi3wELVNtWPgsA7bjV/p8HPGFoRi5Ml43w/G5xY=";
   };
 
   dontUnpack = true;
