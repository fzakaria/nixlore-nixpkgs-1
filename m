From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apvlv: add anthonyroussel to maintainers
Date: Tue, 26 Mar 2024 16:11:44 +0000
Message-ID: <299239.patch.0d86a49d5471@nixpkgs.nixlore.dev>
In-Reply-To: <299239@nixpkgs.nixlore.dev>
References: <299239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299239/commits/0d86a49d54710edaa6f23e913dbe57671d3391f8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/apvlv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/apvlv/default.nix b/pkgs/applications/misc/apvlv/default.nix
index 77632c4820ba..577176932351 100644
--- a/pkgs/applications/misc/apvlv/default.nix
+++ b/pkgs/applications/misc/apvlv/default.nix
@@ -107,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
       with Vim-like behaviour.
     '';
     mainProgram = "apvlv";
-    maintainers = with lib.maintainers; [ ardumont ];
+    maintainers = with lib.maintainers; [ ardumont anthonyroussel ];
     platforms = lib.platforms.linux;
   };
 })
