From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] workflows/nixpkgs-vet: remove outdated comment
Date: Fri, 13 Jun 2025 10:03:21 +0000
Message-ID: <416398.patch.169f6493284a@nixpkgs.nixlore.dev>
In-Reply-To: <416398@nixpkgs.nixlore.dev>
References: <416398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416398/commits/169f6493284af5b6c70fbcf45f9ba34641cc50d1
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are using a concurrency group by now.

(cherry picked from commit 07173e1bfd4a9f447ee8fed040bcafd794e45208)
---
 .github/workflows/nixpkgs-vet.yml | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/.github/workflows/nixpkgs-vet.yml b/.github/workflows/nixpkgs-vet.yml
index df0ce2401c4c..0843117e14c7 100644
--- a/.github/workflows/nixpkgs-vet.yml
+++ b/.github/workflows/nixpkgs-vet.yml
@@ -17,9 +17,6 @@ concurrency:
 
 permissions: {}
 
-# We don't use a concurrency group here, because the action is triggered quite often (due to the PR edit trigger), and contributors would get notified on any canceled run.
-# There is a feature request for suppressing notifications on concurrency-canceled runs: https://github.com/orgs/community/discussions/13015
-
 defaults:
   run:
     shell: bash
