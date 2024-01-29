From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 2.1.1 to 2.4.1
Date: Mon, 29 Jan 2024 11:48:06 +0000
Message-ID: <284754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284754
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 2.1.1 to 2.4.1.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v2.4.1</h2>
<h2>What's Changed</h2>

- fix: rendering templates due to missing brackets by `@​jschmid1` <https://github.com/jschmid1> in korthout/backport-action#410 <https://redirect.github.com/korthout/backport-action/pull/410>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v2.4.0...v2.4.1 <https://github.com/korthout/backport-action/compare/v2.4.0...v2.4.1>
<h2>Backport-action v2.4.0</h2>
<h2>What's Changed</h2>
The new `${pull_description}` placeholder <https://github.com/korthout/backport-action#placeholders> allows you to copy the original pull request's description to the backported PR. This can be helpful if the body contains links to ticketing systems, related documents etc.

- Add `${pull_description}` placeholder by `@​jschmid1` <https://github.com/jschmid1> in korthout/backport-action#409 <https://redirect.github.com/korthout/backport-action/pull/409>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v2.3.0...v2.4.0 <https://github.com/korthout/backport-action/compare/v2.3.0...v2.4.0>
<h2>Backport-action v2.3.0</h2>
<h2>What's Changed</h2>
This release introduces a new `created_pull_numbers` output <https://github.com/korthout/backport-action#outputs> that you can use in successive steps. For example, label the created pull requests or trigger your CI on the created pull requests <https://redirect.github.com/korthout/backport-action/issues/403>. Massive thanks to `@​GuyAv46` <https://github.com/GuyAv46> for this contribution.

- Add `created_pull_numbers` output by `@​GuyAv46` <https://github.com/GuyAv46> in korthout/backport-action#404 <https://redirect.github.com/korthout/backport-action/pull/404>

<h2>New Contributors</h2>

- `@​GuyAv46` <https://github.com/GuyAv46> made their first contribution in korthout/backport-action#404 <https://redirect.github.com/korthout/backport-action/pull/404>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v2.2.0...v2.3.0 <https://github.com/korthout/backport-action/compare/v2.2.0...v2.3.0>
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

</blockquote>
... (truncated)

Commits

- `e8161d6` <https://github.com/korthout/backport-action/commit/e8161d6a0dbfa2651b7daa76cbb75bc7c925bbf3> dist: release 2.4.1
- `2740887` <https://github.com/korthout/backport-action/commit/2740887b8d9fb88f6b5760681af4ec8e6037083c> dist: build new version
- `ec07f3e` <https://github.com/korthout/backport-action/commit/ec07f3ebed7bed80b0bca599f62d80696da9d9a0> Merge pull request #410 <https://redirect.github.com/korthout/backport-action/issues/410> from jschmid1/fix/template-rendering
- `75b4a31` <https://github.com/korthout/backport-action/commit/75b4a31e0ebd542d32b841976d44f5ea206e51c9> fix: rendering templates due to missing brackets
- `4e7a901` <https://github.com/korthout/backport-action/commit/4e7a9017281328af5f90da75811038d809578573> dist: release 2.5.0-SNAPSHOT
- `79b9f24` <https://github.com/korthout/backport-action/commit/79b9f245a4132c5bf4bca01c7526cfea24059c03> dist: release 2.4.0
- `8546a41` <https://github.com/korthout/backport-action/commit/8546a417ed6a4c0a7296b6373bf5ba65937772bb> Merge pull request #409 <https://redirect.github.com/korthout/backport-action/issues/409> from jschmid1/feat/pull_description_body
- `29fedd9` <https://github.com/korthout/backport-action/commit/29fedd9c934e40c0070c8c8d9b8843f6d1b26329> docs: reorder the placeholders alphanumerically
- `258a18b` <https://github.com/korthout/backport-action/commit/258a18ba7f3c1e690a9e16739faf469d021d43b9> docs: align pull_description placeholder text
- `ba84c7a` <https://github.com/korthout/backport-action/commit/ba84c7a0105bf08e022a22ccfc40f247c9ceaf24> feat: add `pull_description` to placeholders
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/08bafb375e6e9a9a2b53a744b987e5d81a133191...e8161d6a0dbfa2651b7daa76cbb75bc7c925bbf3>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=2.1.1&new-version=2.4.1)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/284754
base-commit: 5d34f071b571e51af419889b257339d520109c98
