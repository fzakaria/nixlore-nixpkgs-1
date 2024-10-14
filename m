From: "datafoo" <34766150+datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.elixir-lsp.vscode-elixir-ls: 0.24.0 -> 0.24.1
Date: Mon, 14 Oct 2024 07:08:36 +0000
Message-ID: <348467.patch.e6369781ae78@nixpkgs.nixlore.dev>
In-Reply-To: <348467@nixpkgs.nixlore.dev>
References: <348467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348467/commits/e6369781ae789ae64e55a9d93c8e393bca00ee05
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 17eb87f0c17e..d46dd4269c38 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1644,8 +1644,8 @@ let
         mktplcRef = {
           name = "elixir-ls";
           publisher = "JakeBecker";
-          version = "0.24.0";
-          hash = "sha256-zNiKtOeZEO9zVpyF4AE/3FjiEy4jtCSCjB9T8e8PjRE=";
+          version = "0.24.1";
+          hash = "sha256-C6p5IBJ6aKH2/AainIBwIWTPEALtHMkAd9+QnFCzA7c=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/JakeBecker.elixir-ls/changelog";
