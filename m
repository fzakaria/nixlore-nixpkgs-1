From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pairdrop: add diogotcorreia as maintainer
Date: Sun, 02 Feb 2025 16:48:17 +0000
Message-ID: <378874.patch.2a89cc909241@nixpkgs.nixlore.dev>
In-Reply-To: <378874@nixpkgs.nixlore.dev>
References: <378874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378874/commits/2a89cc909241956647e110c7fc68eb104cb11541
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pairdrop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pairdrop/package.nix b/pkgs/by-name/pa/pairdrop/package.nix
index ce06bb7fe791..5224dabfee8c 100644
--- a/pkgs/by-name/pa/pairdrop/package.nix
+++ b/pkgs/by-name/pa/pairdrop/package.nix
@@ -45,6 +45,9 @@ buildNpmPackage rec {
     '';
     homepage = "https://github.com/schlagmichdoch/PairDrop";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ dit7ya ];
+    maintainers = with maintainers; [
+      diogotcorreia
+      dit7ya
+    ];
   };
 }
