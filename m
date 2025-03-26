From: "lactose" <lactose@allthingslinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] emacs-macport: add lactose to maintainers
Date: Wed, 26 Mar 2025 21:19:37 +0000
Message-ID: <393512.patch.e69459daa70f@nixpkgs.nixlore.dev>
In-Reply-To: <393512@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512/commits/e69459daa70f1c496dc5a0142449d894a02ab034
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/sources.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index b13971fb4d26..ebc99e067f86 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -89,7 +89,9 @@ let
               matthewbauer
               panchoh
             ];
-            "macport" = with lib.maintainers; [ ];
+            "macport" = with lib.maintainers; [
+              lactose
+            ];
           }
           .${variant};
         platforms =
