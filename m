From: "Jean-Francois Labonte" <jefflabonte@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode: Add jefflabonte to maintainers
Date: Wed, 12 Feb 2025 16:56:34 +0000
Message-ID: <381506.patch.6efa0791551d@nixpkgs.nixlore.dev>
In-Reply-To: <381506@nixpkgs.nixlore.dev>
References: <381506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381506/commits/6efa0791551dab3dc540045b71d58bc81ae06f22
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index a82406dd1e6d..d002b3a0c34d 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -110,6 +110,7 @@ callPackage ./generic.nix rec {
       synthetica
       bobby285271
       johnrtitor
+      jefflabonte
     ];
     platforms = [
       "x86_64-linux"
