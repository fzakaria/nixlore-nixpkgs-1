From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/si/simp/package.nix
Date: Thu, 30 May 2024 07:43:50 +0000
Message-ID: <315825.patch.cf949dce2c86@nixpkgs.nixlore.dev>
In-Reply-To: <315825@nixpkgs.nixlore.dev>
References: <315825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315825/commits/cf949dce2c869e8783a835fbf9e3ea5571086d2c
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/si/simp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simp/package.nix b/pkgs/by-name/si/simp/package.nix
index caebdfd51f48..7b71dead7117 100644
--- a/pkgs/by-name/si/simp/package.nix
+++ b/pkgs/by-name/si/simp/package.nix
@@ -77,7 +77,7 @@ rustPlatform.buildRustPackage rec {
   '';
 
   meta = {
-    description = "A fast and simple GPU-accelerated image manipulation program";
+    description = "Fast and simple GPU-accelerated image manipulation program";
     homepage = "https://github.com/Kl4rry/simp";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ oluceps ];
