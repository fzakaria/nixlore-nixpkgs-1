From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/check-by-name: Mention who to ping for trouble
Date: Sat, 24 Aug 2024 23:19:33 +0000
Message-ID: <337120.patch.32b96d344998@nixpkgs.nixlore.dev>
In-Reply-To: <337120@nixpkgs.nixlore.dev>
References: <337120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337120/commits/32b96d3449984b0025dd0296ec328da9051daa5f
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The check-by-name team can't be looking through all PRs to see if anybody
is struggling.
---
 .github/workflows/check-by-name.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/check-by-name.yml b/.github/workflows/check-by-name.yml
index 34c9e0632b5e..59eb6c857f64 100644
--- a/.github/workflows/check-by-name.yml
+++ b/.github/workflows/check-by-name.yml
@@ -120,5 +120,6 @@ jobs:
           else
             exitCode=$?
             echo "To run locally: ./maintainers/scripts/check-by-name.sh $GITHUB_BASE_REF https://github.com/$GITHUB_REPOSITORY.git"
+            echo "If you're having trouble, ping @NixOS/nixpkgs-check-by-name"
             exit "$exitCode"
           fi
