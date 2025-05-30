From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/check-cherry-picks: add staging as pickable branch again
Date: Fri, 30 May 2025 11:16:22 +0000
Message-ID: <412312.patch.dc2f6da00bc3@nixpkgs.nixlore.dev>
In-Reply-To: <412312@nixpkgs.nixlore.dev>
References: <412312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412312/commits/dc2f6da00bc3cd8b82b4dcae185ff2a8f6672d17
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was accidentally removed in
ea636d1728f25328511401c4919eec96e7426de0, left-over from debugging.

(cherry picked from commit 6847270de2df51637ec2d3b1d382d8cb89163585)
---
 ci/check-cherry-picks.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/check-cherry-picks.sh b/ci/check-cherry-picks.sh
index 612174925f57..427f28a237ab 100755
--- a/ci/check-cherry-picks.sh
+++ b/ci/check-cherry-picks.sh
@@ -11,7 +11,7 @@ fi
 # Make sure we are inside the nixpkgs repo, even when called from outside
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
-PICKABLE_BRANCHES="master release-??.?? staging-??.?? haskell-updates python-updates"
+PICKABLE_BRANCHES="master staging release-??.?? staging-??.?? haskell-updates python-updates"
 problem=0
 
 # Not everyone calls their remote "origin"
