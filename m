From: "Zane Dufour" <zane@znd4.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-town: 21.0.0 -> 21.1.0
Date: Mon, 23 Jun 2025 22:56:25 +0000
Message-ID: <419405.patch.34519077d014@nixpkgs.nixlore.dev>
In-Reply-To: <419405@nixpkgs.nixlore.dev>
References: <419405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419405/commits/34519077d01423e5739550e02db0062ed28ef651
X-GitHub-Login: znd4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re https://github.com/git-town/git-town/issues/4995, git-town 21.0.0 is
**super broken** for some (?) users. Panic on almost every invocation
---
 pkgs/by-name/gi/git-town/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-town/package.nix b/pkgs/by-name/gi/git-town/package.nix
index 5eca702dc9d6..f0a810a1d75c 100644
--- a/pkgs/by-name/gi/git-town/package.nix
+++ b/pkgs/by-name/gi/git-town/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule rec {
   pname = "git-town";
-  version = "21.0.0";
+  version = "21.1.0";
 
   src = fetchFromGitHub {
     owner = "git-town";
     repo = "git-town";
     tag = "v${version}";
-    hash = "sha256-Wnp3qkF7e358uGftBy5vi3GandyZsAyxESvgUFB7mmM=";
+    hash = "sha256-T+5qZBziXiCeCJJaW/EcbgnRLv+AUKDD4ODKbJKvbjY=";
   };
 
   vendorHash = null;
