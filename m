From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-cherry-picks workflow: don't run for staging-next PRs
Date: Wed, 12 Jun 2024 20:11:30 +0000
Message-ID: <319371.patch.205203322087@nixpkgs.nixlore.dev>
In-Reply-To: <319371@nixpkgs.nixlore.dev>
References: <319371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319371/commits/205203322087c6caed9b9b3f960b356b4e845bae
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/check-cherry-picks.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/check-cherry-picks.yml b/.github/workflows/check-cherry-picks.yml
index 0bee949c3dbc..67a5506bcc19 100644
--- a/.github/workflows/check-cherry-picks.yml
+++ b/.github/workflows/check-cherry-picks.yml
@@ -4,6 +4,7 @@ on:
     branches:
      - 'release-**'
      - 'staging-**'
+     - '!staging-next'
 
 permissions: {}
 
