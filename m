From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode: remove folder and text mimetype associations
Date: Sat, 10 Aug 2024 17:51:20 +0000
Message-ID: <333735.patch.dead77e11747@nixpkgs.nixlore.dev>
In-Reply-To: <333735@nixpkgs.nixlore.dev>
References: <333735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333735/commits/dead77e1174742eb220104f6b04d36e531669b98
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/microsoft/vscode/pull/209510.
---
 pkgs/applications/editors/vscode/generic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index d9ca7cf41eba..f2807a1b592d 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -134,7 +134,6 @@ in
       startupNotify = true;
       startupWMClass = shortName;
       categories = [ "Utility" "TextEditor" "Development" "IDE" ];
-      mimeTypes = [ "text/plain" "inode/directory" ];
       keywords = [ "vscode" ];
       actions.new-empty-window = {
         name = "New Empty Window";
