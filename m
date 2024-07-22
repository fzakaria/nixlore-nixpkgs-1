From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] ci: init directory
Date: Mon, 22 Jul 2024 14:48:16 +0000
Message-ID: <329172.patch.5f1fbdaff650@nixpkgs.nixlore.dev>
In-Reply-To: <329172@nixpkgs.nixlore.dev>
References: <329172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329172/commits/5f1fbdaff650df5928fb2a933a19365daf7323c1
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This creates a new directory for all CI support files, will be populated
in future commits.

(cherry picked from commit 13599930cb314ca9335fbb9dcb31acc4342f748d)
---
 .github/CODEOWNERS | 3 ++-
 ci/README.md       | 4 ++++
 2 files changed, 6 insertions(+), 1 deletion(-)
 create mode 100644 ci/README.md

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index eaa434d3d0bf..f1f2eb462a1d 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -11,8 +11,9 @@
 # This also holds true for GitHub teams. Since almost none of our teams have write
 # permissions, you need to list all members of the team with commit access individually.
 
-# GitHub actions
+# CI
 /.github/workflows @NixOS/Security @Mic92 @zowoq
+/ci @infinisil
 
 # EditorConfig
 /.editorconfig @Mic92 @zowoq
diff --git a/ci/README.md b/ci/README.md
new file mode 100644
index 000000000000..79dc4b3bce71
--- /dev/null
+++ b/ci/README.md
@@ -0,0 +1,4 @@
+# CI support files
+
+This directory contains files to support CI, such as [GitHub Actions](https://github.com/NixOS/nixpkgs/tree/master/.github/workflows) and [Ofborg](https://github.com/nixos/ofborg).
+This is in contrast with [`maintainers/scripts`](`../maintainers/scripts`) which is for human use instead.
