From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sudo-rs: add myself as maintainer
Date: Wed, 07 May 2025 18:41:22 +0000
Message-ID: <405013.patch.07931771e801@nixpkgs.nixlore.dev>
In-Reply-To: <405013@nixpkgs.nixlore.dev>
References: <405013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405013/commits/07931771e8014bbf88a110fdb3b90a2191493bbb
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
