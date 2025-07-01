From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] .github/ISSUE_TEMPLATE: remove 24.11 references
Date: Tue, 01 Jul 2025 12:49:11 +0000
Message-ID: <421486.patch.7a31ddea37d9@nixpkgs.nixlore.dev>
In-Reply-To: <421486@nixpkgs.nixlore.dev>
References: <421486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421486/commits/7a31ddea37d998b8f0d5813e71abda0a6a6e75c0
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

24.11 is unmaintained now
---
 .github/ISSUE_TEMPLATE/01_bug_report.yml        | 1 -
 .github/ISSUE_TEMPLATE/02_bug_report_darwin.yml | 1 -
 .github/ISSUE_TEMPLATE/03_bug_report_nixos.yml  | 1 -
 .github/ISSUE_TEMPLATE/04_build_failure.yml     | 1 -
 .github/ISSUE_TEMPLATE/05_update_request.yml    | 1 -
 .github/ISSUE_TEMPLATE/06_module_request.yml    | 1 -
 6 files changed, 6 deletions(-)

diff --git a/.github/ISSUE_TEMPLATE/01_bug_report.yml b/.github/ISSUE_TEMPLATE/01_bug_report.yml
index e0ec7544c83b..8deac1129874 100644
--- a/.github/ISSUE_TEMPLATE/01_bug_report.yml
+++ b/.github/ISSUE_TEMPLATE/01_bug_report.yml
@@ -37,7 +37,6 @@ body:
         - "Please select a version."
         - "- Unstable (25.11)"
         - "- Stable (25.05)"
-        - "- Previous Stable (24.11)"
       default: 0
     validations:
       required: true
diff --git a/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml b/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
index 980c7dd2bb2c..48ed14747bdb 100644
--- a/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
+++ b/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
@@ -37,7 +37,6 @@ body:
         - "Please select a version."
         - "- Unstable (25.11)"
         - "- Stable (25.05)"
-        - "- Previous Stable (24.11)"
       default: 0
     validations:
       required: true
diff --git a/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml b/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
index 9a6834cf9810..de8ac36e467f 100644
--- a/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
+++ b/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
@@ -37,7 +37,6 @@ body:
         - "Please select a version."
         - "- Unstable (25.11)"
         - "- Stable (25.05)"
-        - "- Previous Stable (24.11)"
       default: 0
     validations:
       required: true
diff --git a/.github/ISSUE_TEMPLATE/04_build_failure.yml b/.github/ISSUE_TEMPLATE/04_build_failure.yml
index 4060900452a7..df44b8a985c0 100644
--- a/.github/ISSUE_TEMPLATE/04_build_failure.yml
+++ b/.github/ISSUE_TEMPLATE/04_build_failure.yml
@@ -39,7 +39,6 @@ body:
         - "Please select a version."
         - "- Unstable (25.11)"
         - "- Stable (25.05)"
-        - "- Previous Stable (24.11)"
       default: 0
     validations:
       required: true
diff --git a/.github/ISSUE_TEMPLATE/05_update_request.yml b/.github/ISSUE_TEMPLATE/05_update_request.yml
index a0f076973d7b..695921a70263 100644
--- a/.github/ISSUE_TEMPLATE/05_update_request.yml
+++ b/.github/ISSUE_TEMPLATE/05_update_request.yml
@@ -39,7 +39,6 @@ body:
         - "Please select a version."
         - "- Unstable (25.11)"
         - "- Stable (25.05)"
-        - "- Previous Stable (24.11)"
       default: 0
     validations:
       required: true
diff --git a/.github/ISSUE_TEMPLATE/06_module_request.yml b/.github/ISSUE_TEMPLATE/06_module_request.yml
index cdd7908041a5..f1c7e3cc8f7e 100644
--- a/.github/ISSUE_TEMPLATE/06_module_request.yml
+++ b/.github/ISSUE_TEMPLATE/06_module_request.yml
@@ -37,7 +37,6 @@ body:
         - "Please select a version."
         - "- Unstable (25.11)"
         - "- Stable (25.05)"
-        - "- Previous Stable (24.11)"
       default: 0
     validations:
       required: true
