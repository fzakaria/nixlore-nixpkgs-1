From: "Trim21" <trim21.me@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/tools/go-task/default.nix
Date: Tue, 08 Oct 2024 20:23:47 +0000
Message-ID: <347340.patch.0fc21dc5c4fe@nixpkgs.nixlore.dev>
In-Reply-To: <347340@nixpkgs.nixlore.dev>
References: <347340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347340/commits/0fc21dc5c4fe7fb9eb931ae45c4cd06a7c7bbca7
X-GitHub-Login: trim21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/go-task/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
index be3a20ab13bd..09cb7e2a7462 100644
--- a/pkgs/development/tools/go-task/default.nix
+++ b/pkgs/development/tools/go-task/default.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
   version = "3.39.2";
 
   src = fetchFromGitHub {
-    owner = pname;
+    owner = "go-task";
     repo = "task";
     rev = "refs/tags/v${version}";
     hash = "sha256-B5o3oAey7zJg5JBf4GO69cLmVbnkKedkjWP108XRGR8=";
