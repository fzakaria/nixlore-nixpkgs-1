From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/59] zenn-cli: 0.1.157 -> 0.1.159
Date: Sat, 10 May 2025 08:36:54 +0000
Message-ID: <405825.patch.553e460cc0b6@nixpkgs.nixlore.dev>
In-Reply-To: <405825@nixpkgs.nixlore.dev>
References: <405825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405825/commits/553e460cc0b63c27dd2871d21c95e69c0a551848
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zenn-dev/zenn-editor/compare/refs/tags/0.1.157...refs/tags/0.1.159

Changelog: https://github.com/zenn-dev/zenn-editor/releases/tag/0.1.159
---
 pkgs/by-name/ze/zenn-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zenn-cli/package.nix b/pkgs/by-name/ze/zenn-cli/package.nix
index 0abf85d292aa..eac27008ec60 100644
--- a/pkgs/by-name/ze/zenn-cli/package.nix
+++ b/pkgs/by-name/ze/zenn-cli/package.nix
@@ -35,13 +35,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenn-cli";
-  version = "0.1.157";
+  version = "0.1.159";
 
   src = fetchFromGitHub {
     owner = "zenn-dev";
     repo = "zenn-editor";
     tag = finalAttrs.version;
-    hash = "sha256-1+5UaSYtY00F+1oJfovLIBPnmfRnKpIkQHpxb93rO2k=";
+    hash = "sha256-q28XSsGf+Uz+FTRwyu1xg/8bnYxuL6Jt+t3mk0CcWGY=";
     # turborepo requires .git directory
     leaveDotGit = true;
   };
