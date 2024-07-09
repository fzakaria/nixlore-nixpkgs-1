From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert ".envrc: init for new shell.nix"
Date: Tue, 09 Jul 2024 09:30:16 +0000
Message-ID: <325793.patch.58add4f8e96c@nixpkgs.nixlore.dev>
In-Reply-To: <325793@nixpkgs.nixlore.dev>
References: <325793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325793/commits/58add4f8e96c6dfcd36be0332adcc9efad8b46a4
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f0160baa7af871ec9fed4e9ec6758104e6c8e0a0.

This is an anti-feature for this project.
---
 .envrc             | 1 -
 .github/CODEOWNERS | 1 -
 .gitignore         | 1 -
 3 files changed, 3 deletions(-)
 delete mode 100644 .envrc

diff --git a/.envrc b/.envrc
deleted file mode 100644
index 1d953f4bd735..000000000000
--- a/.envrc
+++ /dev/null
@@ -1 +0,0 @@
-use nix
diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 5b19f29f2611..dbd27825653a 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -19,7 +19,6 @@
 # Develompent support
 /.editorconfig @Mic92 @zowoq
 /shell.nix @infinisil @NixOS/Security
-/.envrc @infinisil @NixOS/Security
 
 # Libraries
 /lib                        @infinisil
diff --git a/.gitignore b/.gitignore
index d8d8847c5679..e9db2abd3c1e 100644
--- a/.gitignore
+++ b/.gitignore
@@ -20,7 +20,6 @@ tags
 /doc/manual.pdf
 /source/
 .version-suffix
-.direnv
 
 .DS_Store
 .mypy_cache
