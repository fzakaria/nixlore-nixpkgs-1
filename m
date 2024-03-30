From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] httpdirfs: add anthonyroussel to maintainers
Date: Sat, 30 Mar 2024 16:14:38 +0000
Message-ID: <300265.patch.4bc9e0221b2e@nixpkgs.nixlore.dev>
In-Reply-To: <300265@nixpkgs.nixlore.dev>
References: <300265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300265/commits/4bc9e0221b2e942087a987f622f3ef3d1b4e649a
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/httpdirfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/httpdirfs/default.nix b/pkgs/tools/filesystems/httpdirfs/default.nix
index ea0f1a4ac4ee..54d16dbfcbb5 100644
--- a/pkgs/tools/filesystems/httpdirfs/default.nix
+++ b/pkgs/tools/filesystems/httpdirfs/default.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/fangfufu/httpdirfs";
     license = lib.licenses.gpl3Only;
     mainProgram = "httpdirfs";
-    maintainers = with lib.maintainers; [ sbruder schnusch ];
+    maintainers = with lib.maintainers; [ sbruder schnusch anthonyroussel ];
     platforms = lib.platforms.unix;
   };
 })
