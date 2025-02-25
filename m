From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cosmic-icons: add HeitorAugustoLN as a maintainer
Date: Tue, 25 Feb 2025 17:48:40 +0000
Message-ID: <385069.patch.ffaaa6b19b0e@nixpkgs.nixlore.dev>
In-Reply-To: <385069@nixpkgs.nixlore.dev>
References: <385069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385069/commits/ffaaa6b19b0e52eb45926d0441c50d5d8cbb81cb
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-icons/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-icons/package.nix b/pkgs/by-name/co/cosmic-icons/package.nix
index 471ebe7cf478..57f66abeebad 100644
--- a/pkgs/by-name/co/cosmic-icons/package.nix
+++ b/pkgs/by-name/co/cosmic-icons/package.nix
@@ -46,6 +46,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = with lib.licenses; [
       cc-by-sa-40
     ];
-    maintainers = with lib.maintainers; [ a-kenji ];
+    maintainers = with lib.maintainers; [
+      a-kenji
+      HeitorAugustoLN
+    ];
   };
 })
