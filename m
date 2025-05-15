From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] sudo-rs: add myself as maintainer
Date: Thu, 15 May 2025 23:12:00 +0000
Message-ID: <407471.patch.e56caa54b019@nixpkgs.nixlore.dev>
In-Reply-To: <407471@nixpkgs.nixlore.dev>
References: <407471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407471/commits/e56caa54b0190fbb4d64e13a2e790a97120253cb
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07931771e8014bbf88a110fdb3b90a2191493bbb)
---
 pkgs/by-name/su/sudo-rs/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
index 8a4337d6ed91..cf5dd060d5c0 100644
--- a/pkgs/by-name/su/sudo-rs/package.nix
+++ b/pkgs/by-name/su/sudo-rs/package.nix
@@ -87,7 +87,10 @@ rustPlatform.buildRustPackage rec {
       asl20
       mit
     ];
-    maintainers = with maintainers; [ nicoo ];
+    maintainers = with maintainers; [
+      nicoo
+      rvdp
+    ];
     mainProgram = "sudo";
     platforms = platforms.linux;
   };
