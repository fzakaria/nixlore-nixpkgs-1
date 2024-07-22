From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.wat-mode: remove redundant commentary
Date: Mon, 22 Jul 2024 20:16:07 +0000
Message-ID: <329232.patch.bd8ac353db4f@nixpkgs.nixlore.dev>
In-Reply-To: <329232@nixpkgs.nixlore.dev>
References: <329232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329232/commits/bd8ac353db4f13fd5da98aaea96162d9ab730e7f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a standard procedure to remove manual packages that were promoted to
MELPA.

Further, the issue remains open since its inception at 2022-07-01:

https://github.com/devonsparks/wat-mode/issues/1
---
 .../emacs/elisp-packages/manual-packages/wat-mode/default.nix   | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix
index 22113321d0aa..e4bb260d14b4 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix
@@ -1,5 +1,3 @@
-# Manually packaged until it is upstreamed to melpa
-# See https://github.com/devonsparks/wat-mode/issues/1
 {
   lib,
   melpaBuild,
