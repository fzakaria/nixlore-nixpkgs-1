From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.notdeft: fix build
Date: Fri, 23 Aug 2024 20:51:03 +0000
Message-ID: <336866.patch.1c7b9e2cddd6@nixpkgs.nixlore.dev>
In-Reply-To: <336866@nixpkgs.nixlore.dev>
References: <336866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336866/commits/1c7b9e2cddd6a4ae4dd1221d04b68844f2745997
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/notdeft/package.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
index f5e5f7cf9278..7554fd5983ea 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
@@ -56,7 +56,7 @@ melpaBuild {
   '';
 
   preInstall = ''
-    install -D --target-directory=$out/bin source/notdeft-xapian
+    install -D --target-directory=$out/bin notdeft-xapian
   '';
 
   ignoreCompilationError = false;
