From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] workflows/backport: fix typo
Date: Mon, 05 May 2025 16:00:58 +0000
Message-ID: <404407.patch.e4b08dffa873@nixpkgs.nixlore.dev>
In-Reply-To: <404407@nixpkgs.nixlore.dev>
References: <404407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404407/commits/e4b08dffa873444e66736640f389aa079f1dd8aa
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 50f6847c351f5d9f77a3298a1389c3cbb7c04352)
---
 .github/workflows/backport.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index a38150e470b3..2231dafff20a 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -43,7 +43,7 @@ jobs:
             Bot-based backport to `${target_branch}`, triggered by a label in #${pull_number}.
 
             * [ ] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
-              * Even as a non-commiter, if you find that it is not acceptable, leave a comment.
+              * Even as a non-committer, if you find that it is not acceptable, leave a comment.
 
       - name: "Add 'has: port to stable' label"
         if: steps.backport.outputs.created_pull_numbers != ''
