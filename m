From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vscode-extensions.pkief.material-icon-theme: fix meta
Date: Sun, 17 Dec 2023 00:22:30 +0000
Message-ID: <274852.patch.748d072c3360@nixpkgs.nixlore.dev>
In-Reply-To: <274852@nixpkgs.nixlore.dev>
References: <274852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274852/commits/748d072c336075a888604c991ce1b16efa94adaa
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 80aab4d6e718..0e432984b971 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3331,7 +3331,10 @@ let
           sha256 = "sha256-xxOEUvMjqJbl8lONB/So2NoIAVPOxysTq2YQY3iHGqo=";
         };
         meta = {
+          description = "Material Design file/folder icon theme for VSCode";
+          homepage = "https://github.com/PKief/vscode-material-icon-theme/blob/main/README.md";
           license = lib.licenses.mit;
+          maintainers = [ ];
         };
       };
 
