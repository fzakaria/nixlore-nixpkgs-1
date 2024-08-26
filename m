From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.consult-gh: set ignoreCompilationError to false
Date: Mon, 26 Aug 2024 12:43:01 +0000
Message-ID: <337465.patch.edbeaa802c41@nixpkgs.nixlore.dev>
In-Reply-To: <337465@nixpkgs.nixlore.dev>
References: <337465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337465/commits/edbeaa802c41dcee9d6e43c68f3cfb4f4759d642
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: https://github.com/NixOS/nixpkgs/issues/335411
---
 .../emacs/elisp-packages/manual-packages/consult-gh/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
index c70ec74ee763..cbeee76c172d 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
@@ -30,6 +30,8 @@ melpaBuild {
 
   propagatedUserEnvPkgs = [ gh ];
 
+  ignoreCompilationError = false;
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
