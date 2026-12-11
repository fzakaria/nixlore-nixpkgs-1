From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vscode-extensions.rocq-prover.vsrocq: disable auto updates
Date: Fri, 11 Dec 2026 22:11:12 +0000
Message-ID: <601052.patch.7ce8fd1ebed5@nixpkgs.nixlore.dev>
In-Reply-To: <601052@nixpkgs.nixlore.dev>
References: <601052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601052/commits/7ce8fd1ebed53cdd48c24f26501ef96913b5c829
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it did not respect the joint update requirement.

Assisted-by: Copilot with Claude Sonnet 5
(cherry picked from commit 6a442162dc17a2394c9dda92b6b052f44dde5173)
---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b5c00ed6955e..5aeb64fe9e5d 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4092,7 +4092,7 @@ let
           publisher = "rocq-prover";
           name = "vsrocq";
           # When updating the version here, also update the language server vsrocq-language-server
-          version = "2.5.0";
+          version = "2.5.0"; # nixpkgs-update: no auto update
           hash = "sha256-05YrIKtZRmEjs+QSzsCyIxajRmSLgoCkNUDti+w97Fw=";
         };
         meta = {
