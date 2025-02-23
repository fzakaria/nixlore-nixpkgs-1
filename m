From: "0xTheFr34k" <57847472+0xTheFr34k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/by-name/fi/find_dc/package.nix
Date: Sun, 23 Feb 2025 00:14:45 +0000
Message-ID: <384374.patch.23451281dcf2@nixpkgs.nixlore.dev>
In-Reply-To: <384374@nixpkgs.nixlore.dev>
References: <384374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384374/commits/23451281dcf2e9654fb270ab26bf343a030985ff
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 pkgs/by-name/fi/find_dc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/find_dc/package.nix b/pkgs/by-name/fi/find_dc/package.nix
index a2522101f79e..cfd5444d199c 100644
--- a/pkgs/by-name/fi/find_dc/package.nix
+++ b/pkgs/by-name/fi/find_dc/package.nix
@@ -7,7 +7,7 @@ pkgs.buildGoModule rec {
   src = pkgs.fetchFromGitHub {
     owner = "0xthefr34k";
     repo = "find_dc";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-rPw0H2jlCyeAKGLCR1Gvisv+hHCCmyRWi1k+i5zzxTg=";
   };
 
