From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildVscodeExtension: remove unused parameter `src`
Date: Sat, 15 Mar 2025 17:04:14 +0000
Message-ID: <390180.patch.7e022a68d457@nixpkgs.nixlore.dev>
In-Reply-To: <390180@nixpkgs.nixlore.dev>
References: <390180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390180/commits/7e022a68d457d9ece55c65b0b755c9e0eec491c6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/vscode-utils.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
index ad1abe7f9402..acea5cb1a229 100644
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
