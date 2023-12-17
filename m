From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vscode-extensions.pkief.material-product-icons: fix meta
Date: Sun, 17 Dec 2023 00:22:32 +0000
Message-ID: <274852.patch.3407cc90c384@nixpkgs.nixlore.dev>
In-Reply-To: <274852@nixpkgs.nixlore.dev>
References: <274852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274852/commits/3407cc90c384a42d0fca1dbd27680dfc0cc2746a
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 02d614f5aeee..1ac866e90cff 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3346,7 +3346,10 @@ let
           sha256 = "sha256-F6sukBQ61pHoKTxx88aa8QMLDOm9ozPF9nonIH34C7Q=";
         };
         meta = {
+          description = "Material Design product icon theme for VSCode";
+          homepage = "https://github.com/PKief/vscode-material-product-icons/blob/main/README.md";
           license = lib.licenses.mit;
+          maintainers = [ ];
         };
       };
 
