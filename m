From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pufferpanel: remove ckie from maintainers
Date: Wed, 28 Feb 2024 09:08:10 +0000
Message-ID: <292039.patch.e583fb0c95b3@nixpkgs.nixlore.dev>
In-Reply-To: <292039@nixpkgs.nixlore.dev>
References: <292039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292039/commits/e583fb0c95b3903cc4a891e31f1ece5c22c2e80c
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pufferpanel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pufferpanel/package.nix b/pkgs/by-name/pu/pufferpanel/package.nix
index 171746e9166a..71f64808652a 100644
--- a/pkgs/by-name/pu/pufferpanel/package.nix
+++ b/pkgs/by-name/pu/pufferpanel/package.nix
@@ -127,7 +127,7 @@ buildGoModule rec {
     description = "A free, open source game management panel";
     homepage = "https://pufferpanel.com";
     license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ ckie tie ];
+    maintainers = with maintainers; [ tie ];
     mainProgram = "pufferpanel";
   };
 }
