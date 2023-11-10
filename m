From: "Tim Kleinschmidt" <tim.kleinschmidt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.charliermarsh.ruff: 2023.40.0 -> 2023.50.0
Date: Fri, 10 Nov 2023 11:46:50 +0000
Message-ID: <266651.patch.306bafc34725@nixpkgs.nixlore.dev>
In-Reply-To: <266651@nixpkgs.nixlore.dev>
References: <266651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266651/commits/306bafc3472500f178f08fd665a98ab0fbc144b2
X-GitHub-Login: Azd325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index d0a6df037831..3b67bdc12c68 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -700,8 +700,8 @@ let
         mktplcRef = {
           name = "ruff";
           publisher = "charliermarsh";
-          version = "2023.40.0";
-          sha256 = "sha256-Ym76WtKvz18NgxH9o8O/Ozn+/AtqLvjJs8ffLhPOWkQ=";
+          version = "2023.50.0";
+          sha256 = "sha256-Lnkc5SL5IW8s7b+x1HaXEhavQEsBe06kSRa4YEm4O38=";
         };
         meta = {
           license = lib.licenses.mit;
