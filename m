From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] chore: format ISSUE_TEMPLATE files
Date: Mon, 07 Apr 2025 20:45:27 +0000
Message-ID: <396914.patch.8eab5d2c02b0@nixpkgs.nixlore.dev>
In-Reply-To: <396914@nixpkgs.nixlore.dev>
References: <396914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396914/commits/8eab5d2c02b00f8c3c860e0688b558e182093e8f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/ISSUE_TEMPLATE/01_bug_report.yml        | 2 +-
 .github/ISSUE_TEMPLATE/02_bug_report_darwin.yml | 2 +-
 .github/ISSUE_TEMPLATE/03_bug_report_nixos.yml  | 2 +-
 .github/ISSUE_TEMPLATE/04_build_failure.yml     | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/.github/ISSUE_TEMPLATE/01_bug_report.yml b/.github/ISSUE_TEMPLATE/01_bug_report.yml
index 01f1a227f13c..e30489871523 100644
--- a/.github/ISSUE_TEMPLATE/01_bug_report.yml
+++ b/.github/ISSUE_TEMPLATE/01_bug_report.yml
@@ -91,7 +91,7 @@ body:
     id: "metadata"
     attributes:
       label: "System metadata"
-      description: "Please run `nix-shell -p nix-info --run \"nix-info -m\"` on a terminal and paste the output of that command here."
+      description: 'Please run `nix-shell -p nix-info --run "nix-info -m"` on a terminal and paste the output of that command here.'
     validations:
       required: true
   - type: "textarea"
diff --git a/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml b/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
index 16be2865d977..89d7d559c428 100644
--- a/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
+++ b/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
@@ -91,7 +91,7 @@ body:
     id: "metadata"
     attributes:
       label: "System metadata"
-      description: "Please run `nix-shell -p nix-info --run \"nix-info -m\"` on a terminal and paste the output of that command here."
+      description: 'Please run `nix-shell -p nix-info --run "nix-info -m"` on a terminal and paste the output of that command here.'
     validations:
       required: true
   - type: "dropdown"
diff --git a/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml b/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
index b285dd11cfb9..9614a70a29a7 100644
--- a/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
+++ b/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
@@ -91,7 +91,7 @@ body:
     id: "metadata"
     attributes:
       label: "System metadata"
-      description: "Please run `nix-shell -p nix-info --run \"nix-info -m\"` on a terminal and paste the output of that command here."
+      description: 'Please run `nix-shell -p nix-info --run "nix-info -m"` on a terminal and paste the output of that command here.'
     validations:
       required: true
   - type: "textarea"
diff --git a/.github/ISSUE_TEMPLATE/04_build_failure.yml b/.github/ISSUE_TEMPLATE/04_build_failure.yml
index c672361dd56a..a38ea1ed1171 100644
--- a/.github/ISSUE_TEMPLATE/04_build_failure.yml
+++ b/.github/ISSUE_TEMPLATE/04_build_failure.yml
@@ -98,7 +98,7 @@ body:
     id: "metadata"
     attributes:
       label: "System metadata"
-      description: "Please run `nix-shell -p nix-info --run \"nix-info -m\"` on a terminal and paste the output of that command here."
+      description: 'Please run `nix-shell -p nix-info --run "nix-info -m"` on a terminal and paste the output of that command here.'
     validations:
       required: true
   - type: "textarea"
