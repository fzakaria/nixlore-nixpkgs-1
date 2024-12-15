From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GitHub actions may fail with refs/pull/<number>/merge not found when PR is merged immediately after changing title
Date: Sun, 15 Dec 2024 14:46:48 +0000
Message-ID: <365382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365382
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

See e.g.
- https://github.com/NixOS/nixpkgs/actions/runs/12339697729
- https://github.com/NixOS/nixpkgs/actions/runs/12339713317
- https://github.com/NixOS/nixpkgs/actions/runs/12339713307
- https://github.com/NixOS/nixpkgs/actions/runs/12339713316

## Steps To Reproduce

See issue title

## Expected behavior

GitHub action either uses the merged commit or skips execution.

## Additional context

## Metadata

## Notify maintainers

For Codeowners specifically: @infinisil 

It affects other checks too.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365382
