From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 2.0.0 to 2.1.0
Date: Mon, 06 Nov 2023 11:50:12 +0000
Message-ID: <265838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265838
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 2.0.0 to 2.1.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v2.1.0</h2>
<h2>What's Changed</h2>

- Support copying milestone, assignees, and requested reviewers by `@​jschmid1` <https://github.com/jschmid1> in korthout/backport-action#394 <https://redirect.github.com/korthout/backport-action/pull/394>

- use `copy_assignees` <https://github.com/korthout/backport-action#copy_assignees> to copy the assignees
- use `copy_milestone` <https://github.com/korthout/backport-action#copy_milestone> to copy the milestone
- use `copy_requested_reviewers` <https://github.com/korthout/backport-action#copy_requested_reviewers> to copy the requested reviewers

<h2>New Contributors</h2>

- `@​jschmid1` <https://github.com/jschmid1> made their first contribution in korthout/backport-action#394 <https://redirect.github.com/korthout/backport-action/pull/394>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v2.0.0...v2.1.0 <https://github.com/korthout/backport-action/compare/v2.0.0...v2.1.0>
</blockquote>

Commits

- `cb79e4e` <https://github.com/korthout/backport-action/commit/cb79e4e5f46c7d7d653dd3d5fa8a9b0a945dfe4b> dist: release 2.1.0
- `6013a12` <https://github.com/korthout/backport-action/commit/6013a121008637b7f025d8075f6e49063124c8a1> dist: build new artifacts
- `c5eeb33` <https://github.com/korthout/backport-action/commit/c5eeb337b7ccb01fcac129ada386c71f115e2029> Merge pull request #394 <https://redirect.github.com/korthout/backport-action/issues/394> from jschmid1/main
- `185de06` <https://github.com/korthout/backport-action/commit/185de069d2405281d4249cf55cb26d67593e849b> style: apply formatting
- `51ff34e` <https://github.com/korthout/backport-action/commit/51ff34ebce5ffb9d045e029f00ef19c346297018> fix: align error logs
- `45f65af` <https://github.com/korthout/backport-action/commit/45f65af739fd8b3088300ab38f481063830f969c> fix: copy requested reviewers not reviewers
- `fe78391` <https://github.com/korthout/backport-action/commit/fe78391473d575e6193777b453c44af3deab04d3> docs: align the input wording
- `397d7f2` <https://github.com/korthout/backport-action/commit/397d7f21bdb6faa9236edd2524d76088c24b3726> docs: specify false as default for new inputs
- `364fd87` <https://github.com/korthout/backport-action/commit/364fd879b22c4e31d5e44145f4898d6d485f38d2> docs: sort inputs lexicographically
- `0283b4d` <https://github.com/korthout/backport-action/commit/0283b4db12e69320797b31f7a50a5a1f2f567e2a> feat: add support for milestone, assignees and reviewers
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/v2.0.0...v2.1.0>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=2.0.0&new-version=2.1.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

Dependabot will resolve any conflicts with this PR as long as you don't alter it yourself. You can also trigger a rebase manually by commenting `@dependabot rebase`.

[//]: # (dependabot-automerge-start)
[//]: # (dependabot-automerge-end)

---

Dependabot commands and options
You can trigger Dependabot actions by commenting on this PR:
- `@dependabot rebase` will rebase this PR
- `@dependabot recreate` will recreate this PR, overwriting any edits that have been made to it
- `@dependabot merge` will merge this PR after your CI passes on it
- `@dependabot squash and merge` will squash and merge this PR after your CI passes on it
- `@dependabot cancel merge` will cancel a previously requested merge and block automerging
- `@dependabot reopen` will reopen this PR if it is closed
- `@dependabot close` will close this PR and stop Dependabot recreating it. You can achieve the same result by closing it manually
- `@dependabot show <dependency name> ignore conditions` will show all of the ignore conditions of the specified dependency
- `@dependabot ignore this major version` will close this PR and stop Dependabot creating any more for this major version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this minor version` will close this PR and stop Dependabot creating any more for this minor version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this dependency` will close this PR and stop Dependabot creating any more for this dependency (unless you reopen the PR or upgrade to it yourself)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/265838
base-commit: 89fd59c12a39fc06ccd54fe04c8ba4c1fa076146
