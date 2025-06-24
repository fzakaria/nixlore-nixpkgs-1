From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/ISSUE_TEMPLATE: add config.yml to explain why package requests were removed
Date: Tue, 24 Jun 2025 16:45:42 +0000
Message-ID: <419618.patch.6d09ce6cc990@nixpkgs.nixlore.dev>
In-Reply-To: <419618@nixpkgs.nixlore.dev>
References: <419618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419618/commits/6d09ce6cc99094d0b6000ff2e2497cffd81e5cf4
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/ISSUE_TEMPLATE/config.yml | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 .github/ISSUE_TEMPLATE/config.yml

diff --git a/.github/ISSUE_TEMPLATE/config.yml b/.github/ISSUE_TEMPLATE/config.yml
new file mode 100644
index 000000000000..bedb09af29bb
--- /dev/null
+++ b/.github/ISSUE_TEMPLATE/config.yml
@@ -0,0 +1,23 @@
+blank_issues_enabled: true
+contact_links:
+  - name: Package Request
+    url: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests
+    about: |
+      Package requests were removed, as maintainers should generally try to package stuff
+      that they use. There's an increased risk of breakage being unnoticed over time, and
+      a broken package is often worse than no package. Since the notability requirement
+      for a project to be accepted into nixpkgs is trivial (there should be a potential
+      userbase of at least 5, and for libraries, there must be at least one dependency),
+      there is no longer any reason to accept package requests. You should instead try to
+      package it yourself. It'll take a few hours to learn how to do it, but if you like
+      NixOS, it's worth it. See the following resource to get familiar with the process:
+
+      https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests
+
+      Then, reference the language-specific document in the `doc/languages-frameworks`
+      directory for next steps, or view the rendered manual:
+
+      https://nixos.org/manual/nixpkgs/stable/#chap-language-support
+
+      See https://github.com/NixOS/nixpkgs/pull/391926 for the discussion surrounding
+      this decision.
