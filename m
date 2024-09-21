From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenn-cli: 0.1.155 -> 0.1.157
Date: Sat, 21 Sep 2024 05:39:36 +0000
Message-ID: <343430.patch.2b38e1e0a933@nixpkgs.nixlore.dev>
In-Reply-To: <343430@nixpkgs.nixlore.dev>
References: <343430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343430/commits/2b38e1e0a933bef3bb7700afaad6081345a2dc3f
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zenn-dev/zenn-editor/compare/refs/tags/0.1.155...0.1.157

Changelog: https://github.com/zenn-dev/zenn-editor/releases/tag/0.1.157
---
 pkgs/by-name/ze/zenn-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zenn-cli/package.nix b/pkgs/by-name/ze/zenn-cli/package.nix
index 4c8d205b4393..e6fbacccaf7b 100644
--- a/pkgs/by-name/ze/zenn-cli/package.nix
+++ b/pkgs/by-name/ze/zenn-cli/package.nix
@@ -35,13 +35,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenn-cli";
-  version = "0.1.155";
+  version = "0.1.157";
 
   src = fetchFromGitHub {
     owner = "zenn-dev";
     repo = "zenn-editor";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-3SM57DRCz8VuizyUrW6sI9FuBq4NrjoCqriEYUQg27M=";
+    hash = "sha256-1+5UaSYtY00F+1oJfovLIBPnmfRnKpIkQHpxb93rO2k=";
     # turborepo requires .git directory
     leaveDotGit = true;
   };
