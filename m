From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/REVIEWING: Init nixpkgs review checklist
Date: Tue, 15 Jul 2025 16:25:45 +0000
Message-ID: <425491.patch.42616b305966@nixpkgs.nixlore.dev>
In-Reply-To: <425491@nixpkgs.nixlore.dev>
References: <425491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425491/commits/42616b30596634dcfe6fad391ca7c3afdd27cb9b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/REVIEWING.md | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 pkgs/REVIEWING.md

diff --git a/pkgs/REVIEWING.md b/pkgs/REVIEWING.md
new file mode 100644
index 000000000000..b281a00b60f2
--- /dev/null
+++ b/pkgs/REVIEWING.md
@@ -0,0 +1,7 @@
+# Nixpkgs Review Checklist
+
+This is a list of things to look out for when reviewing PRs. A PR satisfying all of these points doesn't mean it's suitable to be merged, nor does failing a point mean it's unsuitable, rather this is meant to help centralize the list that every nixpkgs reviewer eventually starts to make. More important entries should be towards the top, even if they are only relevant to very few PRs (use your best judgment). This is not to duplicate the various contributing guidelines, although items such as "If the PR touches files in `pkgs/development/python-modules`, review `doc/languages-frameworks/python.section.md`" are useful, as these files change over time and reminders to review them are useful.
+
+ * Even if ofborg shows the PR as evaluating correctly, it's possible that other changes to nixpkgs have since made it cause evaluation errors. If the PR is over one month old and it touches non-package files, suggest rebasing it on top of the latest `master`, `staging`, or `staging-next`, as applicable.
+ * If the PR touches files in `pkgs/development/python-modules`, review `doc/languages-frameworks/python.section.md`
+ * If the PR touches files in `pkgs/applications/editors/vscode/extensions`, review `pkgs/applications/editors/vscode/extensions/README.md`
