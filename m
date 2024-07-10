From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.lsp-bridge: add setuptools for python 3.12
Date: Wed, 10 Jul 2024 22:10:02 +0000
Message-ID: <326203.patch.93ae7487b6fb@nixpkgs.nixlore.dev>
In-Reply-To: <326203@nixpkgs.nixlore.dev>
References: <326203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326203/commits/93ae7487b6fba4301cfc4c69c53e13a9fbeb475f
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Distutils was removed in python 3.12, so we need to add setuptools
---
 .../emacs/elisp-packages/manual-packages/lsp-bridge/default.nix  | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
index 944fc6c49463..453afa049e26 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
@@ -22,6 +22,7 @@ let
     orjson
     paramiko
     rapidfuzz
+    setuptools
     sexpdata
     six
   ]);
