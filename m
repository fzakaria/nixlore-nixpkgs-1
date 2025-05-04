From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/labels: fix wrong yaml file
Date: Sun, 04 May 2025 18:00:15 +0000
Message-ID: <404167.patch.de670fa46645@nixpkgs.nixlore.dev>
In-Reply-To: <404167@nixpkgs.nixlore.dev>
References: <404167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404167/commits/de670fa46645033491f265417047ecdeac648bab
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
