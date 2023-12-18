From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 2.1.1 to 2.3.0
Date: Mon, 18 Dec 2023 11:28:57 +0000
Message-ID: <275181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275181
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 2.1.1 to 2.3.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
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

- build(deps): bump `@​types/dedent` from 0.7.1 to 0.7.2 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#396 <https://redirect.github.com/korthout/backport-action/pull/396>

<h2>New Contributors</h2>

- `@​chillleader` <https://github.com/chillleader> made their first contribution in korthout/backport-action#401 <https://redirect.github.com/korthout/backport-action/pull/401>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v2.1.0...v2.2.0 <https://github.com/korthout/backport-action/compare/v2.1.0...v2.2.0>
</blockquote>

Commits

- `addffea` <https://github.com/korthout/backport-action/commit/addffea45a2f0b5682f1d5ba0506f45bc18bf174> dist: release 2.3.0
- `3fbdf41` <https://github.com/korthout/backport-action/commit/3fbdf41e30dc690a31c818b25b0e9d8a763caa9e> Merge pull request #402 <https://redirect.github.com/korthout/backport-action/issues/402> from korthout/dependabot/npm_and_yarn/prettier-3.1.1
- `518c779` <https://github.com/korthout/backport-action/commit/518c7793413e6fc437e633c9e82a60a13db39451> Merge pull request #404 <https://redirect.github.com/korthout/backport-action/issues/404> from GuyAv46/main
- `598ae04` <https://github.com/korthout/backport-action/commit/598ae045a24beea4c24ee845bb38143d8458a593> dist: build new release
- `56bbfb0` <https://github.com/korthout/backport-action/commit/56bbfb0d31bc29f1970dbed24b46fa9a9cdd66b8> fix: rename output to created_pull_numbers
- `14ae080` <https://github.com/korthout/backport-action/commit/14ae0809f2e8ab355c609f825d89f4d0f24e7481> build and pack
- `07b5e6c` <https://github.com/korthout/backport-action/commit/07b5e6c68617ac64e694d7d50e2a054c6e360eae> formatting
- `7c7755d` <https://github.com/korthout/backport-action/commit/7c7755d343b8414d8617897fc4e96bc3311a7957> update readme and action.yml
- `8a76cca` <https://github.com/korthout/backport-action/commit/8a76cca4761f1c86dbabd693847d1b53f4270fb5> adding successful PR numbers to the outputs
- `1752b1a` <https://github.com/korthout/backport-action/commit/1752b1ae170961e760c3ae1f0b7d245390d2e21a> build(deps-dev): bump prettier from 3.1.0 to 3.1.1
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/08bafb375e6e9a9a2b53a744b987e5d81a133191...addffea45a2f0b5682f1d5ba0506f45bc18bf174>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=2.1.1&new-version=2.3.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/275181
base-commit: 698b37918c36b8de81733a57f9c7f43f4de2c502
