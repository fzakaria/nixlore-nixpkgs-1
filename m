From: "Silvan Mosberger" <nca@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ci/OWNERS: Fix path of codeowners.yml
Date: Sat, 26 Oct 2024 14:59:37 +0000
Message-ID: <351461.patch.56e9a30c12cb@nixpkgs.nixlore.dev>
In-Reply-To: <351461@nixpkgs.nixlore.dev>
References: <351461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351461/commits/56e9a30c12cbfa8e064f8dd4348942013584c220
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/NixOS/nixpkgs/pull/351446

(cherry picked from commit cd691f8864a82a36334067a0b16f9d668c5d9ecb)
---
 ci/OWNERS | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 8904c846e816..ad39700dde7c 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -11,12 +11,12 @@
 # - There is no need for user/team listed here to have write access.
 # - No reviews will be requested for PRs that target the wrong base branch.
 #
-# Processing of this file is implemented in workflows/codeowners.yml
+# Processing of this file is implemented in workflows/codeowners-v2.yml
 
 # CI
 /.github/workflows @NixOS/Security @Mic92 @zowoq
 /.github/workflows/check-nix-format.yml @infinisil
-/.github/workflows/codeowners.yml @infinisil
+/.github/workflows/codeowners-v2.yml @infinisil
 /ci/OWNERS @infinisil
 /ci @infinisil @philiptaron @NixOS/Security
 
