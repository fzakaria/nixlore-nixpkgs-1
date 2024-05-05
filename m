From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] typos-lsp: add comment
Date: Sun, 05 May 2024 17:24:08 +0000
Message-ID: <309323.patch.03bf238f0186@nixpkgs.nixlore.dev>
In-Reply-To: <309323@nixpkgs.nixlore.dev>
References: <309323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309323/commits/03bf238f01866389a58c3d9163b7e2b1b845ac19
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d62966d066317f0074cbe729273c3372ee7530bd)
---
 pkgs/by-name/ty/typos-lsp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ty/typos-lsp/package.nix b/pkgs/by-name/ty/typos-lsp/package.nix
index 9de7fca6b0bf..0c69a0cf1a4c 100644
--- a/pkgs/by-name/ty/typos-lsp/package.nix
+++ b/pkgs/by-name/ty/typos-lsp/package.nix
@@ -4,6 +4,8 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "typos-lsp";
+  # Please update the corresponding VSCode extension too.
+  # See pkgs/applications/editors/vscode/extensions/tekumara.typos-vscode/default.nix
   version = "0.1.18";
 
   src = fetchFromGitHub {
