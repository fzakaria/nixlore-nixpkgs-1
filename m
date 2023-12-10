From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "maintainer-list: fix tomkoid data"
Date: Sun, 10 Dec 2023 12:03:56 +0000
Message-ID: <273332.patch.25fd8d0f8191@nixpkgs.nixlore.dev>
In-Reply-To: <273332@nixpkgs.nixlore.dev>
References: <273332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273332/commits/25fd8d0f8191828f74e8465e5399dc84ebaafdb0
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit bc0adb23897c2d9a3016d221259ef25f2a140ab1.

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
index 5ed5b7ef4e8a..c078ef348aca 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18552,8 +18552,6 @@
   };
   tomkoid = {
     email = "tomaszierl@outlook.com";
-    github = "Tomkoid";
-    githubId = 67477750;
     name = "Tomkoid";
   };
   tomodachi94 = {
