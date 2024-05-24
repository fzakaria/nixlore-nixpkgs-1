From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] fixup! jp-zip-codes: init at 0-unstable-2024-08-01
Date: Fri, 24 May 2024 10:20:36 +0000
Message-ID: <314248.patch.dda629ddc87c@nixpkgs.nixlore.dev>
In-Reply-To: <314248@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248/commits/dda629ddc87c0a86658f27b6cc387aef416f26aa
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jp-zip-codes/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jp/jp-zip-codes/package.nix b/pkgs/by-name/jp/jp-zip-codes/package.nix
index 84141d46b154..71e20fb4c831 100644
--- a/pkgs/by-name/jp/jp-zip-codes/package.nix
+++ b/pkgs/by-name/jp/jp-zip-codes/package.nix
@@ -36,7 +36,7 @@ stdenvNoCC.mkDerivation {
     description = "Zip files containing japanese zip codes";
     longDescription = "Zip files with japanese zip codes for japanese IME dictionaries";
     homepage = "https://github.com/musjj/jp-zip-codes";
-    license = lib.licenses.unlicense;
+    license = lib.licenses.publicDomain;
     maintainers = with lib.maintainers; [ pineapplehunter ];
     platforms = lib.platforms.all;
     # this does not need to be separately built
