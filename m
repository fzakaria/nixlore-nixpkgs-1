From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.agda2-mode: format using nixfmt-rfc-style
Date: Wed, 17 Jul 2024 20:24:38 +0000
Message-ID: <328015.patch.aeaafee6925e@nixpkgs.nixlore.dev>
In-Reply-To: <328015@nixpkgs.nixlore.dev>
References: <328015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328015/commits/aeaafee6925ee963aaa329f1226bf7a0f9ad31fd
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/agda2-mode/default.nix    | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/agda2-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/agda2-mode/default.nix
index 26292aca4e63..5eec518036ea 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/agda2-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/agda2-mode/default.nix
@@ -1,6 +1,4 @@
-{ melpaBuild
-, haskellPackages
-}:
+{ melpaBuild, haskellPackages }:
 let
   Agda = haskellPackages.Agda;
 in
@@ -15,4 +13,3 @@ melpaBuild {
     description = "Agda2-mode for Emacs extracted from Agda package";
   };
 }
-
