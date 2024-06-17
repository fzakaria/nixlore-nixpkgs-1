From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cemu: add AndersonTorres as maintainer
Date: Mon, 17 Jun 2024 20:01:57 +0000
Message-ID: <320604.patch.ca1a2b752651@nixpkgs.nixlore.dev>
In-Reply-To: <320604@nixpkgs.nixlore.dev>
References: <320604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320604/commits/ca1a2b752651aa11640b0c99f550a2dec9781587
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cemu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
index c5860d3b0b26..0fe171070524 100644
--- a/pkgs/by-name/ce/cemu/package.nix
+++ b/pkgs/by-name/ce/cemu/package.nix
@@ -145,7 +145,7 @@ in stdenv.mkDerivation rec {
     homepage = "https://cemu.info";
     license = licenses.mpl20;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ zhaofengli baduhai ];
+    maintainers = with maintainers; [ zhaofengli baduhai AndersonTorres ];
     mainProgram = "cemu";
   };
 }
