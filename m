From: "phucleeuwu" <125681538+phucleeuwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Thu, 20 Mar 2025 04:06:32 +0000
Message-ID: <391470.patch.eeaf9c6137ac@nixpkgs.nixlore.dev>
In-Reply-To: <391470@nixpkgs.nixlore.dev>
References: <391470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391470/commits/eeaf9c6137ac92b09eeca128f790699d965a8e15
X-GitHub-Login: phucisstupid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/maple-font/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/maple-font/default.nix b/pkgs/data/fonts/maple-font/default.nix
index fbaeaa59a1a8..1a56ad0cf5e8 100644
--- a/pkgs/data/fonts/maple-font/default.nix
+++ b/pkgs/data/fonts/maple-font/default.nix
@@ -14,7 +14,7 @@ let
     }:
     stdenv.mkDerivation rec {
       inherit pname;
-      version = "6.4";
+      version = "7.0";
       src = fetchurl {
         url = "https://github.com/subframe7536/Maple-font/releases/download/v${version}/${pname}.zip";
         inherit sha256;
