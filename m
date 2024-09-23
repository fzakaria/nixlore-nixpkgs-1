From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] emacsPackages.cask: stop setting ignoreCompilationError
Date: Mon, 23 Sep 2024 09:46:10 +0000
Message-ID: <343925.patch.d3e9e03e5483@nixpkgs.nixlore.dev>
In-Reply-To: <343925@nixpkgs.nixlore.dev>
References: <343925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343925/commits/d3e9e03e54839f757cd998597ae118515f4d512d
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It defaults to false now.
---
 .../emacs/elisp-packages/manual-packages/cask/package.nix       | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
index 4334fce6ecbb..654c26074529 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
@@ -46,8 +46,6 @@ melpaBuild (finalAttrs: {
     shut-up
   ];
 
-  ignoreCompilationError = false;
-
   strictDeps = true;
 
   # use melpaVersion so that it works for unstable releases too
