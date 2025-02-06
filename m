From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.lsp-bridge: fix error introduced by git merge
Date: Thu, 06 Feb 2025 15:54:58 +0000
Message-ID: <379854.patch.c04ff867f31b@nixpkgs.nixlore.dev>
In-Reply-To: <379854@nixpkgs.nixlore.dev>
References: <379854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379854/commits/c04ff867f31bfa03478497f20302a640246a0563
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/lsp-bridge/default.nix      | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
index bbd643c531c1..13d04b7b5a23 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
@@ -66,9 +66,6 @@ melpaBuild {
     go
     gopls
     python
-  ];
-
-  nativeCheckInputs = [
     writableTmpDirAsHomeHook
   ];
 
