From: "haruki-nikaidou" <nharuki@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sea-orm-cli: add NikaidouHaruki as a maintainer
Date: Thu, 31 Oct 2024 18:29:20 +0000
Message-ID: <352685.patch.7b7150da159c@nixpkgs.nixlore.dev>
In-Reply-To: <352685@nixpkgs.nixlore.dev>
References: <352685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352685/commits/7b7150da159ca8608168767d5e5103e68dada3f4
X-GitHub-Login: haruki-nikaidou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sea-orm-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/sea-orm-cli/default.nix b/pkgs/development/tools/sea-orm-cli/default.nix
index 6e9df125e3bb..9766fff58f54 100644
--- a/pkgs/development/tools/sea-orm-cli/default.nix
+++ b/pkgs/development/tools/sea-orm-cli/default.nix
@@ -26,6 +26,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://www.sea-ql.org/SeaORM";
     description = " Command line utility for SeaORM";
     license = with licenses; [ mit /* or */ asl20 ];
-    maintainers = with maintainers; [ traxys ];
+    maintainers = with maintainers; [ traxys NikaidouHaruki ];
   };
 }
