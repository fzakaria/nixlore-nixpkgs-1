From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] check-cherry-picks workflow: don't run for staging-next PRs
Date: Thu, 13 Jun 2024 09:06:31 +0000
Message-ID: <319526.patch.6d2010b6cade@nixpkgs.nixlore.dev>
In-Reply-To: <319526@nixpkgs.nixlore.dev>
References: <319526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319526/commits/6d2010b6cade775365ef8982de1976592526a245
X-GitHub-Login: iopq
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
 
