From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "maintainer-list: fix gm6k/zeuner data"
Date: Sun, 10 Dec 2023 12:03:55 +0000
Message-ID: <273332.patch.66957f4e0752@nixpkgs.nixlore.dev>
In-Reply-To: <273332@nixpkgs.nixlore.dev>
References: <273332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273332/commits/66957f4e0752f91b3bdee153b1e39ed7e6b3af89
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3429e794dad2af887b3905b19c89f854fdad8053.

GitHub names/ids are not mandatory for now. See
https://github.com/NixOS/nixpkgs/pull/273220,
https://github.com/NixOS/nixpkgs/pull/272199 and
https://github.com/NixOS/nixpkgs/pull/273146.

Furthermore this user has not consented to their account information being added
to the listing. While we can't reasonably change the git history, we can
revert the change so it won't be included in future revisions.
---
 maintainers/maintainer-list.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 520c1daca56f..5ed5b7ef4e8a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6744,8 +6744,6 @@
   };
   gm6k = {
     email = "nix@quidecco.pl";
-    github = "zeuner";
-    githubId = 2545850;
     name = "Isidor Zeuner";
   };
   gmemstr = {
