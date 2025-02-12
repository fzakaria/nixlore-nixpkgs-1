From: "Raroh73" <96078496+Raroh73@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vscode-extensions.davidanson.vscode-markdownlint: 0.56.0 -> 0.58.2
Date: Wed, 12 Feb 2025 20:48:09 +0000
Message-ID: <381542.patch.ea5b229b85f5@nixpkgs.nixlore.dev>
In-Reply-To: <381542@nixpkgs.nixlore.dev>
References: <381542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381542/commits/ea5b229b85f579955a4b37b644c90fcc921ad406
X-GitHub-Login: Raroh73
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index aebb4e2d96b5..8081904d1945 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1270,8 +1270,8 @@ let
         mktplcRef = {
           name = "vscode-markdownlint";
           publisher = "DavidAnson";
-          version = "0.56.0";
-          hash = "sha256-ITSpPe032XcGIlfRQtJSR0iNTizs85qwfRaTtKwNn50=";
+          version = "0.58.2";
+          hash = "sha256-YAlh5aZN4wqmlyfV+HSOYwmLrrC8SRe8AnYwtSqbtlE=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/DavidAnson.vscode-markdownlint/changelog";
