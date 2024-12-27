From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Fri, 27 Dec 2024 22:07:34 +0000
Message-ID: <368656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub supports [Issue Forms](https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/configuring-issue-templates-for-your-repository#creating-issue-forms), a bespoke way to query users for information when creating issues. This pull request is the culmination of my annoyance at issues like [these](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aclosed+%22Package+request%3A+PACKAGENAME%22), as well as many other [badly-filled-out issues](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A"2.status%3A+invalid").

These forms guide the user in a step-by-step journey to filing actionable issues. We should see far less invalid issues, and far more issues that include all of the necessary information to develop a solution to the problem they raise.

Fixes #351245

## Things done

- [x] No rebuilds, obviously.
- [x] As this is related to the developer experience on GitHub, there's no need for a changelog entry.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/368656
base-commit: c79c52d6ddeccbdfa7366d7cbd732d59ee33c36f
