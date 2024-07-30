From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screego: fix package
Date: Tue, 30 Jul 2024 11:59:33 +0000
Message-ID: <331074.patch.029e043b7760@nixpkgs.nixlore.dev>
In-Reply-To: <331074@nixpkgs.nixlore.dev>
References: <331074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331074/commits/029e043b77606e4fa4aa440f0b9f88a2214f4320
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screego/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/screego/package.nix b/pkgs/by-name/sc/screego/package.nix
index 90ac0304c4fc..923b6e58a509 100644
--- a/pkgs/by-name/sc/screego/package.nix
+++ b/pkgs/by-name/sc/screego/package.nix
@@ -60,7 +60,7 @@ buildGoModule rec {
   ];
 
   postPatch = ''
-    mkdir -p ./ui/build
+    mkdir -p ./ui
     cp -r "${ui}" ./ui/build
   '';
 
