From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] labels: keep them sorted
Date: Fri, 02 May 2025 17:50:18 +0000
Message-ID: <403696.patch.e357e6e1f941@nixpkgs.nixlore.dev>
In-Reply-To: <403696@nixpkgs.nixlore.dev>
References: <403696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403696/commits/e357e6e1f941b01821a996924a81bcd365991085
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already tried and mostly succeeded - but we can do better.
---
 .github/labeler-no-sync.yml | 3 +++
 .github/labeler.yml         | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index 34f87b91e179..b0e7e65edea0 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -1,6 +1,8 @@
 # This file is used by .github/workflows/labels.yml
 # This version uses `sync-labels: false`, meaning that a non-match will NOT remove the label
 
+# keep-sorted start case=no numeric=yes newline_separated=yes skip_lines=1
+
 "backport release-24.11":
   - any:
     - changed-files:
@@ -59,3 +61,4 @@
       - any-glob-to-any-file:
         - doc/**/*
         - nixos/doc/**/*
+# keep-sorted end
diff --git a/.github/labeler.yml b/.github/labeler.yml
index 4c86c6efa30b..f5fe7700a5af 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -1,6 +1,8 @@
 # This file is used by .github/workflows/labels.yml
 # This version uses `sync-labels: true`, meaning that a non-match will remove the label
 
+# keep-sorted start case=no numeric=yes newline_separated=yes skip_lines=1
+
 # NOTE: bsd, darwin and cross-compilation labels are handled by ofborg
 "6.topic: agda":
   - any:
@@ -589,3 +591,5 @@
     - changed-files:
       - any-glob-to-any-file:
         - maintainers/maintainer-list.nix
+
+# keep-sorted end
