From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump actions/checkout from 4.1.3 to 4.1.4
Date: Mon, 29 Apr 2024 11:45:16 +0000
Message-ID: <307735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307735
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/checkout](https://github.com/actions/checkout) from 4.1.3 to 4.1.4.

Release notes
*Sourced from actions/checkout's releases <https://github.com/actions/checkout/releases>.*
<blockquote>
<h2>v4.1.4</h2>
<h2>What's Changed</h2>

- Disable `extensions.worktreeConfig` when disabling `sparse-checkout` by `@​jww3` <https://github.com/jww3> in actions/checkout#1692 <https://redirect.github.com/actions/checkout/pull/1692>
- Add dependabot config by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1688 <https://redirect.github.com/actions/checkout/pull/1688>
- Bump word-wrap from 1.2.3 to 1.2.5 by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1643 <https://redirect.github.com/actions/checkout/pull/1643>
- Bump the minor-actions-dependencies group with 2 updates by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1693 <https://redirect.github.com/actions/checkout/pull/1693>

**Full Changelog**: https://github.com/actions/checkout/compare/v4.1.3...v4.1.4 <https://github.com/actions/checkout/compare/v4.1.3...v4.1.4>
</blockquote>

Changelog
*Sourced from actions/checkout's changelog <https://github.com/actions/checkout/blob/main/CHANGELOG.md>.*
<blockquote>
<h1>Changelog</h1>
<h2>v4.1.4</h2>

- Disable `extensions.worktreeConfig` when disabling `sparse-checkout` by `@​jww3` <https://github.com/jww3> in actions/checkout#1692 <https://redirect.github.com/actions/checkout/pull/1692>
- Add dependabot config by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1688 <https://redirect.github.com/actions/checkout/pull/1688>
- Bump the minor-actions-dependencies group with 2 updates by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1693 <https://redirect.github.com/actions/checkout/pull/1693>
- Bump word-wrap from 1.2.3 to 1.2.5 by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1643 <https://redirect.github.com/actions/checkout/pull/1643>

<h2>v4.1.3</h2>

- Check git version before attempting to disable `sparse-checkout` by `@​jww3` <https://github.com/jww3> in actions/checkout#1656 <https://redirect.github.com/actions/checkout/pull/1656>
- Add SSH user parameter by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1685 <https://redirect.github.com/actions/checkout/pull/1685>
- Update `actions/checkout` version in `update-main-version.yml` by `@​jww3` <https://github.com/jww3> in actions/checkout#1650 <https://redirect.github.com/actions/checkout/pull/1650>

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

</blockquote>
... (truncated)

Commits

- `0ad4b8f` <https://github.com/actions/checkout/commit/0ad4b8fadaa221de15dcec353f45205ec38ea70b> Prep Release v4.1.4 (#1704 <https://redirect.github.com/actions/checkout/issues/1704>)
- `43045ae` <https://github.com/actions/checkout/commit/43045ae669be728bd34ed56fcd1a230c0dc4d8e2> Disable `extensions.worktreeConfig` when disabling `sparse-checkout` (#1692 <https://redirect.github.com/actions/checkout/issues/1692>)
- `37b0821` <https://github.com/actions/checkout/commit/37b082107ba410260a3aaddf93122e04801ce631> Bump the minor-actions-dependencies group with 2 updates (#1693 <https://redirect.github.com/actions/checkout/issues/1693>)
- `9839dc1` <https://github.com/actions/checkout/commit/9839dc14a02ddc6b6995e69eb3ecb98132fc8b6b> Add dependabot config (#1688 <https://redirect.github.com/actions/checkout/issues/1688>)
- `9b4c13b` <https://github.com/actions/checkout/commit/9b4c13b0bfa31b4514c14f74b5a166c2708f43c6> Bump word-wrap from 1.2.3 to 1.2.5 (#1643 <https://redirect.github.com/actions/checkout/issues/1643>)
- See full diff in compare view <https://github.com/actions/checkout/compare/1d96c772d19495a3b5c517cd2bc0cb401ea0529f...0ad4b8fadaa221de15dcec353f45205ec38ea70b>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/checkout&package-manager=github_actions&previous-version=4.1.3&new-version=4.1.4)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/307735
base-commit: 1af7f2fbfe348525ffd5290197fc6dfaa827bd7d
