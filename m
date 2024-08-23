From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.pod-mode: fix build
Date: Fri, 23 Aug 2024 20:52:12 +0000
Message-ID: <336867.patch.a04b802dde5b@nixpkgs.nixlore.dev>
In-Reply-To: <336867@nixpkgs.nixlore.dev>
References: <336867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336867/commits/a04b802dde5b75186f5366305bbab9aa4f7c2c76
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/pod-mode/package.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/package.nix
index 3a42b349c51c..a0ae4574e4d0 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/package.nix
@@ -23,7 +23,7 @@ melpaBuild {
 
   postInstall = ''
     mkdir -p ''${!outputDoc}/share/doc/pod-mode/
-    install -Dm644 -t ''${!outputDoc}/share/doc/pod-mode/ $sourceRoot/ChangeLog $sourceRoot/README
+    install -Dm644 -t ''${!outputDoc}/share/doc/pod-mode/ ChangeLog README
   '';
 
   ignoreCompilationError = false;
