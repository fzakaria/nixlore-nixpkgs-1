From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] buildVscodeExtension: remove unused parameter `src`
Date: Tue, 18 Mar 2025 20:48:33 +0000
Message-ID: <391077.patch.0ba0e054478d@nixpkgs.nixlore.dev>
In-Reply-To: <391077@nixpkgs.nixlore.dev>
References: <391077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391077/commits/0ba0e054478dbf6b3d439bfab07db3c119f4e04a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7e022a68d457d9ece55c65b0b755c9e0eec491c6)
---
 pkgs/applications/editors/vscode/extensions/vscode-utils.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
index 7dd34ce38416..ddf705e27e9c 100644
--- a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
+++ b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
@@ -18,7 +18,6 @@ let
       finalAttrs:
       {
         pname ? null, # Only optional for backward compatibility.
-        src,
         # Same as "Unique Identifier" on the extension's web page.
         # For the moment, only serve as unique extension dir.
         vscodeExtPublisher,
