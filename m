From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taproot-assets: update homepage and description
Date: Fri, 04 Jul 2025 18:21:11 +0000
Message-ID: <422477.patch.bab4f9265ede@nixpkgs.nixlore.dev>
In-Reply-To: <422477@nixpkgs.nixlore.dev>
References: <422477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422477/commits/bab4f9265edec9dabdc70e47ccb75b9a94089042
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The protocol was renamed to Taproot Assets several years ago.
GitHub repo was also renamed.
---
 pkgs/by-name/ta/taproot-assets/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/taproot-assets/package.nix b/pkgs/by-name/ta/taproot-assets/package.nix
index 4f230fdfe359..3b8dda61e1f9 100644
--- a/pkgs/by-name/ta/taproot-assets/package.nix
+++ b/pkgs/by-name/ta/taproot-assets/package.nix
@@ -28,8 +28,8 @@ buildGoModule rec {
   ];
 
   meta = with lib; {
-    description = "Daemon for the Taro protocol specification";
-    homepage = "https://github.com/lightninglabs/taro";
+    description = "Daemon for the Taproot Assets protocol specification";
+    homepage = "https://github.com/lightninglabs/taproot-assets";
     license = licenses.mit;
     maintainers = with maintainers; [ prusnak ];
   };
