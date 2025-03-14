From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] windsend-rs: remove nayeko from maintainers
Date: Fri, 14 Mar 2025 22:03:28 +0000
Message-ID: <389955.patch.2b679b39a364@nixpkgs.nixlore.dev>
In-Reply-To: <389955@nixpkgs.nixlore.dev>
References: <389955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389955/commits/2b679b39a3642639db364f9c05e9ee9da3f729de
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windsend-rs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/windsend-rs/package.nix b/pkgs/by-name/wi/windsend-rs/package.nix
index 7c349f6d76c1..3b2f90726473 100644
--- a/pkgs/by-name/wi/windsend-rs/package.nix
+++ b/pkgs/by-name/wi/windsend-rs/package.nix
@@ -68,7 +68,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/doraemonkeys/WindSend";
     mainProgram = "wind_send";
     license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ nayeko ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.linux;
   };
 }
