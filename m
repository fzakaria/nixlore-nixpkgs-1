From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers-list: remove loveisgrief
Date: Thu, 05 Sep 2024 01:31:14 +0000
Message-ID: <339673.patch.940477d7b929@nixpkgs.nixlore.dev>
In-Reply-To: <339673@nixpkgs.nixlore.dev>
References: <339673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339673/commits/940477d7b9297d3cc4eff2db2ba641d0b2ab815e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now a ghost user. Cleanup of https://github.com/NixOS/nixpkgs/pull/339372

Requested in https://github.com/NixOS/nixpkgs/issues/339089

(cherry picked from commit 5e05977655dc6cfeb99d8b8719176e3b67ceae71)
---
 maintainers/maintainer-list.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fc7f4b2ff9d4..fd8d33a13965 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11499,13 +11499,6 @@
     githubId = 4969294;
     name = "Louis Tim Larsen";
   };
-  loveisgrief = {
-    name = "LoveIsGrief";
-    email = "loveisgrief@tuta.io";
-    github = "LoveIsGrief";
-    githubId = 2829538;
-    keys = [ { fingerprint = "9847 4F48 18C6 4E0A F0C5  3529 E96D 1EDF A053 45EB"; } ];
-  };
   lovek323 = {
     email = "jason@oconal.id.au";
     github = "lovek323";
