From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/codeowners-validator: fix typo in comment
Date: Mon, 02 Jun 2025 14:13:09 +0000
Message-ID: <413244.patch.7753f1290bc2@nixpkgs.nixlore.dev>
In-Reply-To: <413244@nixpkgs.nixlore.dev>
References: <413244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413244/commits/7753f1290bc2d99a09fa3abda4608b2fe1d64637
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

split of from https://github.com/NixOS/nixpkgs/pull/413240 to avoid backporting that PR

(cherry picked from commit c106a5bc279406a70b74c064549e785ca51c13b1)
(cherry picked from commit 5891d3e457c1baf119f178bdd9af6bb39657720f)
---
 ci/codeowners-validator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/codeowners-validator/default.nix b/ci/codeowners-validator/default.nix
index 5c2d5335c35e..76638c6ac116 100644
--- a/ci/codeowners-validator/default.nix
+++ b/ci/codeowners-validator/default.nix
@@ -20,7 +20,7 @@ buildGoModule {
     })
     # Undoes part of the above PR: We don't want to require write access
     # to the repository, that's only needed for GitHub's native CODEOWNERS.
-    # Furthermore, it removes an unneccessary check from the code
+    # Furthermore, it removes an unnecessary check from the code
     # that breaks tokens generated for GitHub Apps.
     ./permissions.patch
     # Allows setting a custom CODEOWNERS path using the OWNERS_FILE env var
