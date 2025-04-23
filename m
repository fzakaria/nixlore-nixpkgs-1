From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sudo-rs: add meta.mainProgram
Date: Wed, 23 Apr 2025 16:05:55 +0000
Message-ID: <401168.patch.c4121db5e083@nixpkgs.nixlore.dev>
In-Reply-To: <401168@nixpkgs.nixlore.dev>
References: <401168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401168/commits/c4121db5e08364ee4eb20511a08b376f08e68f4c
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
