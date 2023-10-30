From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 1.3.1 to 2.0.0
Date: Mon, 30 Oct 2023 11:17:30 +0000
Message-ID: <264336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264336
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 1.3.1 to 2.0.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v2.0.0</h2>
<h2>What's Changed</h2>
**Breaking change**: Support for node16 has been dropped with this release. If you're using self-hosted runners, please ensure that node20 is available. We also recommend using `actions/checkout@v4` alongside `korthout/backport-action@v2`.

- Update from node16 to node20 by `@​korthout` <https://github.com/korthout> in korthout/backport-action#392 <https://redirect.github.com/korthout/backport-action/pull/392>

<h2>Updated Dependencies</h2>

- build(deps): bump actions/checkout from 3 to 4 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#382 <https://redirect.github.com/korthout/backport-action/pull/382>
- build(deps): bump `@​actions/core` from 1.10.0 to 1.10.1 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#385 <https://redirect.github.com/korthout/backport-action/pull/385>
- build(deps): bump `@​types/dedent` from 0.7.0 to 0.7.1 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#388 <https://redirect.github.com/korthout/backport-action/pull/388>
- build(deps): bump `@​actions/github` from 5.1.1 to 6.0.0 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#387 <https://redirect.github.com/korthout/backport-action/pull/387>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v1.4.0...v2.0.0 <https://github.com/korthout/backport-action/compare/v1.4.0...v2.0.0>
<h2>Backport-action v1.4.0</h2>
<h2>What's Changed</h2>

- Use `merge_commits` <https://github.com/korthout/backport-action#merge_commits> input to skip merge commits by `@​korthout` <https://github.com/korthout> in korthout/backport-action#375 <https://redirect.github.com/korthout/backport-action/pull/375> korthout/backport-action#376 <https://redirect.github.com/korthout/backport-action/pull/376> korthout/backport-action#377 <https://redirect.github.com/korthout/backport-action/pull/377>

<h2>Other</h2>

- Update dependencies to latest available

**Full Changelog**: https://github.com/korthout/backport-action/compare/v1.3.0...v1.4.0 <https://github.com/korthout/backport-action/compare/v1.3.0...v1.4.0>
</blockquote>

Commits

- `408fae1` <https://github.com/korthout/backport-action/commit/408fae11ed190c2f91bf15d15af01b8f8b45709b> dist: release 2.0.0
- `30a9582` <https://github.com/korthout/backport-action/commit/30a95826622367f2ea17dbeac093ad7abc47a971> docs(README): bump backport-action to v2
- `5267663` <https://github.com/korthout/backport-action/commit/5267663c343f78dc6b853281575248b779e78032> dist: build new artifacts
- `cea7f1f` <https://github.com/korthout/backport-action/commit/cea7f1ff2c07186ae53d3704f362d60eb541be78> Merge pull request #387 <https://redirect.github.com/korthout/backport-action/issues/387> from korthout/dependabot/npm_and_yarn/actions/github-...
- `77fc610` <https://github.com/korthout/backport-action/commit/77fc610aadb1479bc4a98ef9e464651ae8bb82fb> docs(README): bump actions/checkout to v4
- `1f42167` <https://github.com/korthout/backport-action/commit/1f42167c8072cef7890963a87c48af0839564d90> Merge pull request #392 <https://redirect.github.com/korthout/backport-action/issues/392> from korthout/korthout-node20
- `a94e18c` <https://github.com/korthout/backport-action/commit/a94e18c85e0149be7eb06b61323def817b8da806> ci(release): remove redundant legacy step
- `3601109` <https://github.com/korthout/backport-action/commit/3601109c4770e2c12713de9f052b4077bba0d701> ci: use node20 instead of node16
- `68ba740` <https://github.com/korthout/backport-action/commit/68ba74001bf33f5b95958d371fe9e9449c0dbd69> deps(.github): bump setup-node to v4
- `7b3bfb3` <https://github.com/korthout/backport-action/commit/7b3bfb3521fb25b4ffb55a0cfb8ab3556bb1f1de> dist: require node20
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/v1.3.1...v2.0.0>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=1.3.1&new-version=2.0.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/264336
base-commit: ac1dd9de6ce5e3040c49101f21f204744905f418
