From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop kanielrkirby
Date: Fri, 11 Jul 2025 18:55:12 +0000
Message-ID: <424390.patch.c7fcbca90cf4@nixpkgs.nixlore.dev>
In-Reply-To: <424390@nixpkgs.nixlore.dev>
References: <424390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424390/commits/c7fcbca90cf4021db675373dd1cdf8bf06e83588
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added lazysql in April/June 2024 and became a maintainer for it. Never
joined the nixos org and never interacted with any of the 13 update PRs.
---
 maintainers/maintainer-list.nix     | 6 ------
 pkgs/by-name/la/lazysql/package.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3259e4ac12b0..722609c1bf41 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12985,12 +12985,6 @@
     githubId = 56224949;
     name = "Mia Kanashi";
   };
-  kanielrkirby = {
-    email = "kanielrkirby@runbox.com";
-    github = "kanielrkirby";
-    githubId = 77940607;
-    name = "Kaniel Kirby";
-  };
   karantan = {
     name = "Gasper Vozel";
     email = "karantan@gmail.com";
diff --git a/pkgs/by-name/la/lazysql/package.nix b/pkgs/by-name/la/lazysql/package.nix
index 922928c162c1..1b9aaf58be48 100644
--- a/pkgs/by-name/la/lazysql/package.nix
+++ b/pkgs/by-name/la/lazysql/package.nix
@@ -37,7 +37,7 @@ buildGoModule rec {
     description = "Cross-platform TUI database management tool written in Go";
     homepage = "https://github.com/jorgerojas26/lazysql";
     license = licenses.mit;
-    maintainers = with maintainers; [ kanielrkirby ];
+    maintainers = with maintainers; [ ];
     mainProgram = "lazysql";
   };
 }
