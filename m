From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ci: init directory
Date: Tue, 25 Jun 2024 23:25:15 +0000
Message-ID: <322512.patch.13599930cb31@nixpkgs.nixlore.dev>
In-Reply-To: <322512@nixpkgs.nixlore.dev>
References: <322512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322512/commits/13599930cb314ca9335fbb9dcb31acc4342f748d
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This creates a new directory for all CI support files, will be populated
in future commits.
---
 .github/CODEOWNERS | 3 ++-
 ci/README.md       | 4 ++++
 2 files changed, 6 insertions(+), 1 deletion(-)
 create mode 100644 ci/README.md

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 35f1bacbf5cf..89d8d57cd73d 100644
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
