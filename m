From: "iosmanthus" <myosmanthustree@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix url handler name of vscode-insiders
Date: Tue, 05 Mar 2024 09:11:09 +0000
Message-ID: <293460.patch.7eefe9564095@nixpkgs.nixlore.dev>
In-Reply-To: <293460@nixpkgs.nixlore.dev>
References: <293460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293460/commits/7eefe956409538bf8bf7b04047dc65edd6698066
X-GitHub-Login: iosmanthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: iosmanthus <myosmanthustree@gmail.com>
---
 pkgs/applications/editors/vscode/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 5000393913c1..c348ea15977f 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -150,7 +150,7 @@ in
     icon = "vs${executableName}";
     startupNotify = true;
     categories = [ "Utility" "TextEditor" "Development" "IDE" ];
-    mimeTypes = [ "x-scheme-handler/vscode" ];
+    mimeTypes = [ ("x-scheme-handler/vs${executableName}") ];
     keywords = [ "vscode" ];
     noDisplay = true;
   };
