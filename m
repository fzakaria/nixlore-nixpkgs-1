From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] sudo-rs: add meta.mainProgram
Date: Thu, 15 May 2025 23:11:58 +0000
Message-ID: <407471.patch.f6d931954d72@nixpkgs.nixlore.dev>
In-Reply-To: <407471@nixpkgs.nixlore.dev>
References: <407471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407471/commits/f6d931954d72a91e8a186034e6fe19b269bd402d
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c4121db5e08364ee4eb20511a08b376f08e68f4c)
---
 pkgs/by-name/su/sudo-rs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
index 2706ef823421..b5c24a9a156b 100644
--- a/pkgs/by-name/su/sudo-rs/package.nix
+++ b/pkgs/by-name/su/sudo-rs/package.nix
@@ -84,6 +84,7 @@ rustPlatform.buildRustPackage rec {
       mit
     ];
     maintainers = with maintainers; [ nicoo ];
+    mainProgram = "sudo";
     platforms = platforms.linux;
   };
 }
