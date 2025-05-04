From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] workflows/labels: fix wrong yaml file
Date: Sun, 04 May 2025 12:41:04 +0000
Message-ID: <404107.patch.a5208ab0d4a5@nixpkgs.nixlore.dev>
In-Reply-To: <404107@nixpkgs.nixlore.dev>
References: <404107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404107/commits/a5208ab0d4a5f6707df2872fd71046e74c789504
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit de670fa46645033491f265417047ecdeac648bab)
---
 .github/workflows/labels.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index 284905d62e0b..e3423ce169f4 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -56,5 +56,5 @@ jobs:
           )
         with:
           repo-token: ${{ secrets.GITHUB_TOKEN }}
-          configuration-path: .github/labeler-protected-branches.yml
+          configuration-path: .github/labeler-development-branches.yml
           sync-labels: true
