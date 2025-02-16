From: "Jean-Francois Labonte" <jefflabonte@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vscode: Add jefflabonte to maintainers
Date: Sun, 16 Feb 2025 22:56:08 +0000
Message-ID: <382682.patch.3b5d490d7208@nixpkgs.nixlore.dev>
In-Reply-To: <382682@nixpkgs.nixlore.dev>
References: <382682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382682/commits/3b5d490d7208b2c0814f04bcb15c5ebbcfe1dd15
X-GitHub-Login: 4evy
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
