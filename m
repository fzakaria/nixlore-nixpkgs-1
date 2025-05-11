From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] forgejo-cli: add awwpotato as maintainer
Date: Sun, 11 May 2025 22:54:25 +0000
Message-ID: <406291.patch.e7b5269a9277@nixpkgs.nixlore.dev>
In-Reply-To: <406291@nixpkgs.nixlore.dev>
References: <406291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406291/commits/e7b5269a92771a30bd0152abd9a34dd4c21b493f
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
index 9d148a3ac926..516875024cd9 100644
--- a/pkgs/by-name/fo/forgejo-cli/package.nix
+++ b/pkgs/by-name/fo/forgejo-cli/package.nix
@@ -45,7 +45,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
       mit
     ];
-    maintainers = with lib.maintainers; [ isabelroses ];
+    maintainers = with lib.maintainers; [
+      awwpotato
+      isabelroses
+    ];
     mainProgram = "fj";
   };
 })
