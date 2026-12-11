From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-css-languageserver: 1.149.0 -> 1.150.0
Date: Fri, 11 Dec 2026 21:56:18 +0000
Message-ID: <601048.patch.2ce7f7dd71a6@nixpkgs.nixlore.dev>
In-Reply-To: <601048@nixpkgs.nixlore.dev>
References: <601048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601048/commits/2ce7f7dd71a6d858bc376687466ea653dfd9b809
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-css-languageserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-css-languageserver/package.nix b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
index b2091868ecbf..006482caa4d8 100644
--- a/pkgs/by-name/vs/vscode-css-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vscode-css-languageserver";
-  version = "1.149.0";
+  version = "1.150.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode";
     tag = finalAttrs.version;
-    hash = "sha256-tike1fwusHJ6NMpcrMZwekfKCDeZqiIUW5HMoZYffGM=";
+    hash = "sha256-4xBcPCsfiEbNkWK6HN7JZAHzBeBy4cM5fKE4D3Forxw=";
   };
 
   # pnpm installs the workspace root's dependencies even with `--filter`
