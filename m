From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] ISSUE_TEMPLATE: delete tracking_issue template
Date: Fri, 27 Dec 2024 22:07:36 +0000
Message-ID: <368656.patch.c4433d3b4fff@nixpkgs.nixlore.dev>
In-Reply-To: <368656@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656/commits/c4433d3b4fffae73a315be7058b1b085778a7809
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in #368656.

Approved-by: Yohann Boniface <edhyjox@gmail.com>
Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .github/ISSUE_TEMPLATE/tracking_issue.md | 39 ------------------------
 1 file changed, 39 deletions(-)
 delete mode 100644 .github/ISSUE_TEMPLATE/tracking_issue.md

diff --git a/.github/ISSUE_TEMPLATE/tracking_issue.md b/.github/ISSUE_TEMPLATE/tracking_issue.md
deleted file mode 100644
index a9572f5ea506..000000000000
--- a/.github/ISSUE_TEMPLATE/tracking_issue.md
+++ /dev/null
@@ -1,39 +0,0 @@
----
-name: Tracking issue
-about: Provide an overview on a multi-step effort
-title: 'Tracking issue: ISSUENAME'
-labels: '5.scope: tracking'
-assignees: ''
-
----
-
-### Tracking description
-
-<!--
-Provide a brief summary of the project or multi-step effort. Explain why it is
-necessary and what the goals are.
-
-You may include way to reproduce the problem, screenshots or any information
-that you find relevant.
--->
-
-#### Reference Issue(s)/PR(s)
-
-- ...
-
-### Follow-up issues/notes
-
-<!--
-List any follow-up issues that need to be addressed after the main tasks are
-completed, or any notes related to the project.
--->
-
-#### Additional context
-Add any other context about the problem here.
-
----
-
-Add a :+1: [reaction] to [issues you find important].
-
-[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
-[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
