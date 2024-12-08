From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] resources: fix changelog link
Date: Sun, 08 Dec 2024 13:43:30 +0000
Message-ID: <363218.patch.b0ecd8fd5120@nixpkgs.nixlore.dev>
In-Reply-To: <363218@nixpkgs.nixlore.dev>
References: <363218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363218/commits/b0ecd8fd51203443ec9225416c3abd9375603c58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resources/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
index 5385a7cf8033..9e28c3975938 100644
--- a/pkgs/by-name/re/resources/package.nix
+++ b/pkgs/by-name/re/resources/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://github.com/nokyan/resources/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/nokyan/resources/releases/tag/v${finalAttrs.version}";
     description = "Monitor your system resources and processes";
     homepage = "https://github.com/nokyan/resources";
     license = lib.licenses.gpl3Only;
