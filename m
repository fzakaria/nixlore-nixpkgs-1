From: "shelvacu" <1731537+shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING.md: Add info about PR labels
Date: Tue, 03 Dec 2024 20:02:25 +0000
Message-ID: <361539.patch.4e58ca41aada@nixpkgs.nixlore.dev>
In-Reply-To: <361539@nixpkgs.nixlore.dev>
References: <361539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361539/commits/4e58ca41aada1669e52fdd3dbeaa6aa208207127
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to stumble across the [needs_reviewer](https://github.com/NixOS/nixpkgs/labels/needs_reviewer) and [needs_merger](https://github.com/NixOS/nixpkgs/labels/needs_merger) labels but it seems they're actively used, so put them in the docs about how to get a PR merged.
---
 CONTRIBUTING.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 655e57df2829..1e86b624a14b 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -690,6 +690,9 @@ Ask them nicely whether they still intend to review your PR and find yourself an
 
 - Improve skimmability: use a simple descriptive PR title (details go in commit titles) outlining _what_ is done and _why_.
 - Improve discoverability: apply all relevant labels, tick all relevant PR body checkboxes.
+- Add labels:
+  - If your PR needs a review, add the `needs_reviewer` label
+  - If your PR already has an approving review and is ready to be merged, add the `needs_merger` label
 - Wait. Reviewers frequently browse open PRs and may happen to run across yours and take a look.
 - Get non-committers to review/approve. Many committers filter open PRs for low-hanging fruit that are already been reviewed.
 - [@-mention](https://github.blog/news-insights/mention-somebody-they-re-notified/) someone and ask them nicely
