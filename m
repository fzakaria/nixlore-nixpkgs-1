From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tree-sitter: 0.25.4 -> 0.25.6
Date: Thu, 05 Jun 2025 13:04:34 +0000
Message-ID: <414233.patch.b0ca5ddc9916@nixpkgs.nixlore.dev>
In-Reply-To: <414233@nixpkgs.nixlore.dev>
References: <414233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414233/commits/b0ca5ddc9916f66d40648f20757ed7f56b33d501
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/tree-sitter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index c7ec3be0d4b2..c90290baa0cc 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -30,8 +30,8 @@ let
   # 2) nix-build -A tree-sitter.updater.update-all-grammars
   # 3) Set GITHUB_TOKEN env variable to avoid api rate limit (Use a Personal Access Token from https://github.com/settings/tokens It does not need any permissions)
   # 4) run the ./result script that is output by that (it updates ./grammars)
-  version = "0.25.4";
-  hash = "sha256-6qE/LXAGzV68HHr4lB74vmSn6mGF9EV7enjWOyNQjDQ=";
+  version = "0.25.6";
+  hash = "sha256-2/DF2xyiKi5HAqqeGt1TIMvAWFfZgcfVccK4zrTqq88=";
 
   src = fetchFromGitHub {
     owner = "tree-sitter";
