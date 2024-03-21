From: "Haseeb Majid" <hello@haseebmajid.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/shells/fish/plugins/git-abbr.nix
Date: Thu, 21 Mar 2024 23:21:21 +0000
Message-ID: <297873.patch.a5d9c6fcc275@nixpkgs.nixlore.dev>
In-Reply-To: <297873@nixpkgs.nixlore.dev>
References: <297873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297873/commits/a5d9c6fcc275aba5106f37c98a13fb015b7f0eb4
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/shells/fish/plugins/git-abbr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/git-abbr.nix b/pkgs/shells/fish/plugins/git-abbr.nix
index fdbd111d2924..2ec33f6c7976 100644
--- a/pkgs/shells/fish/plugins/git-abbr.nix
+++ b/pkgs/shells/fish/plugins/git-abbr.nix
@@ -15,7 +15,7 @@ buildFishPlugin rec {
   };
 
   meta = with lib; {
-    description = "Abbreviations for git for the fish shell 🐟.";
+    description = "Abbreviations for git for the fish shell 🐟";
     homepage = "https://github.com/lewisacidic/fish-git-abbr";
     license = licenses.mit;
     maintainers = with maintainers; [hmajid2301];
