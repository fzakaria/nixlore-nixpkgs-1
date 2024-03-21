From: "Haseeb Majid" <hello@haseebmajid.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/shells/fish/plugins/git-abbr.nix
Date: Thu, 21 Mar 2024 23:21:20 +0000
Message-ID: <297873.patch.7907c1da2b87@nixpkgs.nixlore.dev>
In-Reply-To: <297873@nixpkgs.nixlore.dev>
References: <297873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297873/commits/7907c1da2b87eee9d2bb7e57b001488ad2dc376b
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/shells/fish/plugins/git-abbr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/git-abbr.nix b/pkgs/shells/fish/plugins/git-abbr.nix
index b0712cdd176e..fdbd111d2924 100644
--- a/pkgs/shells/fish/plugins/git-abbr.nix
+++ b/pkgs/shells/fish/plugins/git-abbr.nix
@@ -11,7 +11,7 @@ buildFishPlugin rec {
     owner = "lewisacidic";
     repo = "fish-git-abbr";
     rev = "dc590a5b9d9d2095f95f7d90608b48e55bea0b0e";
-    sha256 = "sha256-6z3Wr2t8CP85xVEp6UCYaM2KC9PX4MDyx19f/wjHkb0=";
+    hash = "sha256-6z3Wr2t8CP85xVEp6UCYaM2KC9PX4MDyx19f/wjHkb0=";
   };
 
   meta = with lib; {
