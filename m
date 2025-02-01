From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] workflows: update Ubuntu runner to ubuntu-24.04
Date: Sat, 01 Feb 2025 10:46:57 +0000
Message-ID: <378508.patch.d73550426d22@nixpkgs.nixlore.dev>
In-Reply-To: <378508@nixpkgs.nixlore.dev>
References: <378508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378508/commits/d73550426d2200370199ed538ee87d9fd14347f2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/actions/runner-images/issues/10636
(cherry picked from commit fcfbe6fff4a4daef98bf7e274739553489b55d67)
---
 .github/workflows/periodic-merge-haskell-updates.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/periodic-merge-haskell-updates.yml b/.github/workflows/periodic-merge-haskell-updates.yml
index 6e9268f01117..32d9c54d8593 100644
--- a/.github/workflows/periodic-merge-haskell-updates.yml
+++ b/.github/workflows/periodic-merge-haskell-updates.yml
@@ -26,7 +26,7 @@ jobs:
       contents: write  # for devmasx/merge-branch to merge branches
       pull-requests: write  # for peter-evans/create-or-update-comment to create or update comment
     if: github.repository_owner == 'NixOS'
-    runs-on: ubuntu-22.04
+    runs-on: ubuntu-24.04
     name: git merge-base master staging → haskell-updates
     steps:
       - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
