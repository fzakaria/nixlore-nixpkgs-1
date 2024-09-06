From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] motoc: remove meta.platforms
Date: Fri, 06 Sep 2024 19:20:57 +0000
Message-ID: <340172.patch.e765a3f46694@nixpkgs.nixlore.dev>
In-Reply-To: <340172@nixpkgs.nixlore.dev>
References: <340172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340172/commits/e765a3f466949fa1a7db476ce519ae8626d0ccc3
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/motoc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mo/motoc/package.nix b/pkgs/by-name/mo/motoc/package.nix
index e820522ec97a..eda819a45595 100644
--- a/pkgs/by-name/mo/motoc/package.nix
+++ b/pkgs/by-name/mo/motoc/package.nix
@@ -38,6 +38,5 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ pandapip1 ];
     mainProgram = "motoc";
-    platforms = lib.platforms.all;
   };
 }
