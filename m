From: "Gwenn Le Bihan" <gwenn.lebihan7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jrl-cmakemodules: revert hash change?
Date: Wed, 21 May 2025 13:44:26 +0000
Message-ID: <409427.patch.91b0e256763e@nixpkgs.nixlore.dev>
In-Reply-To: <409427@nixpkgs.nixlore.dev>
References: <409427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409427/commits/91b0e256763e23b0b7b4ef35ea79a2c6d5d34310
X-GitHub-Login: gwennlbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like nix-prefetch-url was not the right call -- why does it build without changing the hash, but with a different git commit ref?
---
 pkgs/by-name/jr/jrl-cmakemodules/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
index 6ced29fe4094..a97ad11e8a2f 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
     owner = "jrl-umi3218";
     repo = "jrl-cmakemodules";
     rev = "3632eb9ed43e29d7acbc5b35d30c9b2aee801702";
-    hash = "sha256-0d6l5gg829b10glmygs56f0ag6dq8jqj3bfiq16j41rb9l2p6fal";
+    hash = "sha256-0o5DKt9BxZlAYTHp/BjzF6eJRP/d6lVlaV5P4xlzKnA=";
   };
 
   nativeBuildInputs = [ cmake ];
