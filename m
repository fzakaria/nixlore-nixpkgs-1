From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump actions/checkout from 4.1.1 to 4.1.3
Date: Mon, 22 Apr 2024 11:31:54 +0000
Message-ID: <305979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305979
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/checkout](https://github.com/actions/checkout) from 4.1.1 to 4.1.3.

Release notes
*Sourced from actions/checkout's releases <https://github.com/actions/checkout/releases>.*
<blockquote>
<h2>v4.1.3</h2>
<h2>What's Changed</h2>

- Update `actions/checkout` version in `update-main-version.yml` by `@​jww3` <https://github.com/jww3> in actions/checkout#1650 <https://redirect.github.com/actions/checkout/pull/1650>
- Check git version before attempting to disable `sparse-checkout` by `@​jww3` <https://github.com/jww3> in actions/checkout#1656 <https://redirect.github.com/actions/checkout/pull/1656>
- Add SSH user parameter by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1685 <https://redirect.github.com/actions/checkout/pull/1685>

**Full Changelog**: https://github.com/actions/checkout/compare/v4.1.2...v4.1.3 <https://github.com/actions/checkout/compare/v4.1.2...v4.1.3>
<h2>v4.1.2</h2>
We are investigating the following issue with this release and have rolled-back the `v4` tag to point to `v4.1.1`

- `sparse-checkout` is not available on git versions prior to 2.27.0 (see actions/checkout#1651 <https://redirect.github.com/actions/checkout/issues/1651>)

<h2>What's Changed</h2>

- Fix: Disable sparse checkout whenever `sparse-checkout` option is not present `@​dscho` <https://github.com/dscho> in actions/checkout#1598 <https://redirect.github.com/actions/checkout/pull/1598>
- Bump tough-cookie from 4.0.0 to 4.1.3 by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1406 <https://redirect.github.com/actions/checkout/pull/1406>
- Bump `@​babel/traverse` from 7.20.5 to 7.24.0 by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1642 <https://redirect.github.com/actions/checkout/pull/1642>

<h2>New Contributors</h2>

- `@​jww3` <https://github.com/jww3> made their first contribution in actions/checkout#1616 <https://redirect.github.com/actions/checkout/pull/1616>

**Full Changelog**: https://github.com/actions/checkout/compare/v4.1.1...v4.1.2 <https://github.com/actions/checkout/compare/v4.1.1...v4.1.2>
</blockquote>

Changelog
*Sourced from actions/checkout's changelog <https://github.com/actions/checkout/blob/main/CHANGELOG.md>.*
<blockquote>
<h1>Changelog</h1>
<h2>v4.1.2</h2>

- Fix: Disable sparse checkout whenever `sparse-checkout` option is not present `@​dscho` <https://github.com/dscho> in actions/checkout#1598 <https://redirect.github.com/actions/checkout/pull/1598>

<h2>v4.1.1</h2>

- Correct link to GitHub Docs by `@​peterbe` <https://github.com/peterbe> in actions/checkout#1511 <https://redirect.github.com/actions/checkout/pull/1511>
- Link to release page from what's new section by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1514 <https://redirect.github.com/actions/checkout/pull/1514>

<h2>v4.1.0</h2>

- Add support for partial checkout filters <https://redirect.github.com/actions/checkout/pull/1396>

<h2>v4.0.0</h2>

- Support fetching without the --progress option <https://redirect.github.com/actions/checkout/pull/1067>
- Update to node20 <https://redirect.github.com/actions/checkout/pull/1436>

<h2>v3.6.0</h2>

- Fix: Mark test scripts with Bash'isms to be run via Bash <https://redirect.github.com/actions/checkout/pull/1377>
- Add option to fetch tags even if fetch-depth &gt; 0 <https://redirect.github.com/actions/checkout/pull/579>

<h2>v3.5.3</h2>

- Fix: Checkout fail in self-hosted runners when faulty submodule are checked-in <https://redirect.github.com/actions/checkout/pull/1196>
- Fix typos found by codespell <https://redirect.github.com/actions/checkout/pull/1287>
- Add support for sparse checkouts <https://redirect.github.com/actions/checkout/pull/1369>

<h2>v3.5.2</h2>

- Fix api endpoint for GHES <https://redirect.github.com/actions/checkout/pull/1289>

<h2>v3.5.1</h2>

- Fix slow checkout on Windows <https://redirect.github.com/actions/checkout/pull/1246>

<h2>v3.5.0</h2>

- Add new public key for known_hosts <https://redirect.github.com/actions/checkout/pull/1237>

<h2>v3.4.0</h2>

- Upgrade codeql actions to v2 <https://redirect.github.com/actions/checkout/pull/1209>
- Upgrade dependencies <https://redirect.github.com/actions/checkout/pull/1210>
- Upgrade `@​actions/io` <https://redirect.github.com/actions/checkout/pull/1225>

<h2>v3.3.0</h2>

- Implement branch list using callbacks from exec function <https://redirect.github.com/actions/checkout/pull/1045>
- Add in explicit reference to private checkout options <https://redirect.github.com/actions/checkout/pull/1050>
- [Fix comment typos (that got added in #770 <https://redirect.github.com/actions/checkout/issues/770>)](actions/checkout#1057 <https://redirect.github.com/actions/checkout/pull/1057>)

<h2>v3.2.0</h2>

- Add GitHub Action to perform release <https://redirect.github.com/actions/checkout/pull/942>
- Fix status badge <https://redirect.github.com/actions/checkout/pull/967>
- Replace datadog/squid with ubuntu/squid Docker image <https://redirect.github.com/actions/checkout/pull/1002>
- Wrap pipeline commands for submoduleForeach in quotes <https://redirect.github.com/actions/checkout/pull/964>
- Update `@​actions/io` to 1.1.2 <https://redirect.github.com/actions/checkout/pull/1029>

</blockquote>
... (truncated)

Commits

- `1d96c77` <https://github.com/actions/checkout/commit/1d96c772d19495a3b5c517cd2bc0cb401ea0529f> Add SSH user parameter (#1685 <https://redirect.github.com/actions/checkout/issues/1685>)
- `cd7d8d6` <https://github.com/actions/checkout/commit/cd7d8d697e10461458bc61a30d094dc601a8b017> Check git version before attempting to disable `sparse-checkout` (#1656 <https://redirect.github.com/actions/checkout/issues/1656>)
- `8410ad0` <https://github.com/actions/checkout/commit/8410ad0602e1e429cee44a835ae9f77f654a6694> Update `actions/checkout` version in `update-main-version.yml` (#1650 <https://redirect.github.com/actions/checkout/issues/1650>)
- `9bb5618` <https://github.com/actions/checkout/commit/9bb56186c3b09b4f86b1c65136769dd318469633> Prep for release of  v4.1.2  (#1649 <https://redirect.github.com/actions/checkout/issues/1649>)
- `8eb1f6a` <https://github.com/actions/checkout/commit/8eb1f6a495037164bea451156472f35fdd6bafc0> Bump `@​babel/traverse` from 7.20.5 to 7.24.0 (#1642 <https://redirect.github.com/actions/checkout/issues/1642>)
- `556e4c3` <https://github.com/actions/checkout/commit/556e4c3cb0b8b54b734286d5439adadcb0a8cb92> Bump tough-cookie from 4.0.0 to 4.1.3 (#1406 <https://redirect.github.com/actions/checkout/issues/1406>)
- `b32f140` <https://github.com/actions/checkout/commit/b32f140b0c872d58512e0a66172253c302617b90> Warn on attempts to publish `test-ubuntu-git` from non-main branch. (#1623 <https://redirect.github.com/actions/checkout/issues/1623>)
- `2650dbd` <https://github.com/actions/checkout/commit/2650dbd060003e3b5ae211e4358852f336b682a7> Give `test-ubuntu-git` its own `README` (#1620 <https://redirect.github.com/actions/checkout/issues/1620>)
- `aadec89` <https://github.com/actions/checkout/commit/aadec899646c8e0f34c52d9219c2faac36626b55> Explicitly disable sparse checkout unless asked for (#1598 <https://redirect.github.com/actions/checkout/issues/1598>)
- `df0bcdd` <https://github.com/actions/checkout/commit/df0bcddf6d6823307c716b56a7ef9c3b25078874> Refine workflow for generating `test-ubuntu-git` (#1617 <https://redirect.github.com/actions/checkout/issues/1617>)
- Additional commits viewable in compare view <https://github.com/actions/checkout/compare/v4.1.1...1d96c772d19495a3b5c517cd2bc0cb401ea0529f>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/checkout&package-manager=github_actions&previous-version=4.1.1&new-version=4.1.3)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/305979
base-commit: ee1428c6543df8ad9f497af343fad8ac6be1d900
