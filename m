From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 2.1.1 to 2.2.0
Date: Mon, 04 Dec 2023 11:06:57 +0000
Message-ID: <272010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272010
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 2.1.1 to 2.2.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v2.2.0</h2>
<h2>What's Changed</h2>
This release introduces a new `experimental` <https://github.com/korthout/backport-action#experimental> input that you can use to configure experimental features. We encourage everyone to try them out and share feedback.
As a first experimental feature, this release adds `detect_merge_method` <https://github.com/korthout/backport-action#detect_merge_method>. When enabled, it cherry-picks the resulting commits based on the detected merge method. Give it a try if you're using the `Squash and merge` or `Rebase and merge` merge method for your pull requests, and please report any issues <https://github.com/korthout/backport-action/issues/new?labels=bug&amp;template=bug_report.md> you encounter.
To enable merge method detection add the following to your backport workflow:
<pre lang="yaml">`using: korthout/backport-action@v2
with:
  experimental: &gt;
    {
      &quot;detect_merge_method&quot;: true
    }
`</pre>
A special shoutout and heartfelt thanks to `@​jschmid1` <https://github.com/jschmid1> for their outstanding contribution to the `detect_merge_method` feature!

- Detect squash and rebase merge methods by `@​jschmid1` <https://github.com/jschmid1> in korthout/backport-action#399 <https://redirect.github.com/korthout/backport-action/pull/399>

<h2>Documentation</h2>

- Avoid loop in backport by comment usage example by `@​jschmid1` <https://github.com/jschmid1> in korthout/backport-action#400 <https://redirect.github.com/korthout/backport-action/pull/400>
- Align event type in usage example by `@​chillleader` <https://github.com/chillleader> in korthout/backport-action#401 <https://redirect.github.com/korthout/backport-action/pull/401>

<h2>Updated Dependencies</h2>

- build(deps): bump `@​types/dedent` from 0.7.1 to 0.7.2 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#396 <https://redirect.github.com/korthout/backport-action/pull/396>

<h2>New Contributors</h2>

- `@​chillleader` <https://github.com/chillleader> made their first contribution in korthout/backport-action#401 <https://redirect.github.com/korthout/backport-action/pull/401>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v2.1.0...v2.2.0 <https://github.com/korthout/backport-action/compare/v2.1.0...v2.2.0>
</blockquote>

Commits

- `b982d29` <https://github.com/korthout/backport-action/commit/b982d297e31f500652b2246cf26714796312bd23> dist: release 2.2.0
- `32e3a3b` <https://github.com/korthout/backport-action/commit/32e3a3b069a2b69c4d0c4f5a0490213b460c7602> dist: build new artifacts
- `13b24fe` <https://github.com/korthout/backport-action/commit/13b24fe3a400d505a350f71aba0e8b95654e2a3f> Merge pull request #399 <https://redirect.github.com/korthout/backport-action/issues/399> from jschmid1/feat/respect-squash-and-rebase-merges
- `1e95a33` <https://github.com/korthout/backport-action/commit/1e95a33c2d379df0b9a995959104e637f8270137> fix: reverse found commits for range
- `4735b06` <https://github.com/korthout/backport-action/commit/4735b06c35cdd58e51757f457fd8532abceb8947> fix: check commits to cherry pick for merges
- `68c7aff` <https://github.com/korthout/backport-action/commit/68c7aff3497280b3b60a1c4895c0c401b7aefaec> fix: remove surrounding quotes from shas
- `995cf04` <https://github.com/korthout/backport-action/commit/995cf0478e7fdf961af7ebee84fdf04e7e73f8f1> fix: store fetched refs indefinitely
- `a34b7c2` <https://github.com/korthout/backport-action/commit/a34b7c2efc7ac394fbb762bf55c7b45f767cdcb8> refactor: remove unused function
- `3b378cd` <https://github.com/korthout/backport-action/commit/3b378cd23ddddde2ba5b2a14b12f971066cad81a> feat: warn about unknown experimental input
- `493766a` <https://github.com/korthout/backport-action/commit/493766a4327563a650fdefe35fbef682db4260c8> docs: describe merge_commit_sha
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/08bafb375e6e9a9a2b53a744b987e5d81a133191...b982d297e31f500652b2246cf26714796312bd23>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=2.1.1&new-version=2.2.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

You can trigger a rebase of this PR by commenting `@dependabot rebase`.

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

> **Note**
> Automatic rebases have been disabled on this pull request as it has been open for over 30 days.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/272010
base-commit: 869a1157c20b5695f927ddfe44283a3369de4132
