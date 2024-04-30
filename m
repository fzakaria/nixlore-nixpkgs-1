From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automate approval badges update through GitHub action
Date: Tue, 30 Apr 2024 06:36:04 +0000
Message-ID: <307917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307917
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When reviewing new packages or updates, people tend to approve the changes proposed without adding the appropriate labels.
Nixpkgs has `approvals: 1`,  `approvals: 2`,  `approvals: 3+` and `approved-by: package-maintainer`  but they are still updated, manually by kind volunteers.

I think this process could be entirely automated through a small GitHub action, and I am surprised that it hasn't been yet.
In the action doc, [there is an example](https://docs.github.com/en/enterprise-server@3.2/actions/using-workflows/events-that-trigger-workflows#running-a-workflow-when-a-pull-request-is-approved) about running a workflow when a pr review is submitted.

I also found [this action](https://github.com/dayone-jp/approvals/blob/main/index.js) that counts the number of PR approvals and [this post](https://github.com/orgs/community/discussions/25374) featuring manual scripts.

This would save time and help filter the pull requests to merge them more quickly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307917
