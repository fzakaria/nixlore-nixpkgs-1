From: "Victor Freire" <victor@freire.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.azdavis.millet: 0.13.5 -> 0.14.2
Date: Thu, 18 Jan 2024 20:10:57 +0000
Message-ID: <281857.patch.8c7eb56512cd@nixpkgs.nixlore.dev>
In-Reply-To: <281857@nixpkgs.nixlore.dev>
References: <281857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281857/commits/8c7eb56512cd735b958ba22c1f732121e5a3ebe2
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index dd94ae1086c5..f3c727473d43 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -378,8 +378,8 @@ let
         mktplcRef = {
           name = "Millet";
           publisher = "azdavis";
-          version = "0.13.5";
-          sha256 = "sha256-sWM7N+axgu1zOGWexR4JVupVmYhZrd4cZz3pmLxRj8Q=";
+          version = "0.14.2";
+          sha256 = "sha256-taa9tdi2eSi0eoFxCVQ5E2fDtivwCF+bn+QQHRXxtEo=";
         };
         nativeBuildInputs = [ jq moreutils ];
         postInstall = ''
