From: "Sebastian Gabriel Trzpiot" <dev@trzpiot.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.foxundermoon.shell-format: 7.1.0 -> 7.2.5
Date: Sat, 30 Dec 2023 07:05:12 +0000
Message-ID: <277672.patch.bfb8e800ef3a@nixpkgs.nixlore.dev>
In-Reply-To: <277672@nixpkgs.nixlore.dev>
References: <277672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277672/commits/bfb8e800ef3a6735c70446deae280c47d244df8f
X-GitHub-Login: trzpiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/foxundermoon/vs-shell-format/releases/tag/7.2.5
- https://github.com/foxundermoon/vs-shell-format/compare/v7.1.0...7.2.5
---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index d7df2dac1b5a..388d5b10bb65 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1480,8 +1480,8 @@ let
         mktplcRef = {
           name = "shell-format";
           publisher = "foxundermoon";
-          version = "7.1.0";
-          sha256 = "09z72mdr5bfdcb67xyzlv7lb9vyjlc3k9ackj4jgixfk40c68cnj";
+          version = "7.2.5";
+          sha256 = "sha256-kfpRByJDcGY3W9+ELBzDOUMl06D/vyPlN//wPgQhByk=";
         };
 
         nativeBuildInputs = [ jq moreutils ];
