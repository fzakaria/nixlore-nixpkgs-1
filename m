From: "Victor Freire" <victor@freire.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ionide.ionide-fsharp: 7.18.2 -> 7.19.1
Date: Thu, 09 May 2024 17:45:10 +0000
Message-ID: <310388.patch.4acdd176f119@nixpkgs.nixlore.dev>
In-Reply-To: <310388@nixpkgs.nixlore.dev>
References: <310388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310388/commits/4acdd176f119f5e547762d961dee8c3f036d3a50
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 8c3347e9aed7..c0ab7f2f8736 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2205,8 +2205,8 @@ let
         mktplcRef = {
           name = "Ionide-fsharp";
           publisher = "Ionide";
-          version = "7.18.2";
-          hash = "sha256-CEeTLiZktp5YzCRxDXa+s8W9N971iQla/FyCr8Co0SQ=";
+          version = "7.19.1";
+          hash = "sha256-QyGt3q00IEXw6YNvx7pFhLS1s44aeiB/U0m3Ow1UdlM=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/Ionide.Ionide-fsharp/changelog";
