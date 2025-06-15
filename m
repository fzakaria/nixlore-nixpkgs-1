From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/workflows: run yamlfmt
Date: Sun, 15 Jun 2025 10:14:10 +0000
Message-ID: <416919.patch.41b092c90c15@nixpkgs.nixlore.dev>
In-Reply-To: <416919@nixpkgs.nixlore.dev>
References: <416919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416919/commits/41b092c90c156c7197b90caf6561a189b047e28d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced after the yamlfmt PR was written.
---
 .github/workflows/build.yml | 4 ++--
 .github/workflows/eval.yml  | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index a46a382ff42d..a9efff4d4a8f 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -24,10 +24,10 @@ jobs:
         include:
           - runner: ubuntu-24.04
             system: x86_64-linux
-            builds: [shell,manual-nixos,lib-tests]
+            builds: [shell, manual-nixos, lib-tests]
           - runner: ubuntu-24.04-arm
             system: aarch64-linux
-            builds: [shell,manual-nixos,manual-nixpkgs,manual-nixpkgs-tests]
+            builds: [shell, manual-nixos, manual-nixpkgs, manual-nixpkgs-tests]
           - runner: macos-13
             system: x86_64-darwin
             builds: [shell]
diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index b5230de2b36c..ea96f792c294 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -251,7 +251,7 @@ jobs:
 
   labels:
     name: Labels
-    needs: [ compare ]
+    needs: [compare]
     uses: ./.github/workflows/labels.yml
     permissions:
       issues: write
