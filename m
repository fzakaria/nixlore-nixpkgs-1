From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.arrterian.nix-env-selector: 1.0.10 -> 1.0.12
Date: Tue, 04 Mar 2025 17:39:47 +0000
Message-ID: <387053.patch.cf1d63451691@nixpkgs.nixlore.dev>
In-Reply-To: <387053@nixpkgs.nixlore.dev>
References: <387053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387053/commits/cf1d63451691d156d48dd2f371cd50aea1323124
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update fixes the extension when used with VSCode 1.97+:
https://github.com/arrterian/nix-env-selector/issues/93
("Plugin stopped working with VSCode 1.97").

(cherry picked from commit 85bde3039f30158d8a08f4a5b4de15eaac5192ad)
---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index cf507f1f1b81..9217f5b6e756 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -358,8 +358,8 @@ let
         mktplcRef = {
           name = "nix-env-selector";
           publisher = "arrterian";
-          version = "1.0.10";
-          hash = "sha256-b3Sr0bwU2VJgl2qcdsUROZ3jnK+YUuzJMySvSD7goj8=";
+          version = "1.0.12";
+          hash = "sha256-xykKAEd+/eKMzKdufQ+wzEIhHFRh4qghWVDKgEJMTs0=";
         };
         meta = {
           license = lib.licenses.mit;
